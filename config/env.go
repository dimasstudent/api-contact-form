package config

import "os"

//
// Parameters:
// 		- key : the name of the variable to retrived
// 		- defaultVal : the default value retrived if variable no set

func GetEnv(key, defaulfVal string) string{
	if value, exists := os.LookupEnv(key); exists && value != "" {
		return value;
	}
	return defaulfVal
}