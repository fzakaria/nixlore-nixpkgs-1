From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phel: 0.13.0 -> 0.16.0
Date: Sun, 01 Dec 2024 11:34:52 +0000
Message-ID: <314348.c2509725573@nixpkgs.nixlore.dev>
In-Reply-To: <314348@nixpkgs.nixlore.dev>
References: <314348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314348#issuecomment-2509725573
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow that works pretty fine now!

```
❯ nix-build -A phel
this derivation will be built:
  /nix/store/afnyrc7i7ldck6vxx01jijj38j85g037-phel-0.16.0.drv
building '/nix/store/afnyrc7i7ldck6vxx01jijj38j85g037-phel-0.16.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/11zwvp0384kyib9ya0f36rn8acq27s0s-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing composerInstallConfigureHook
Validating consistency between composer.lock and /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/composer.lock
Finished composerInstallConfigureHook
Running phase: buildPhase
Executing composerInstallBuildHook
Setting COMPOSER_ROOT_VERSION to 0.16.0
New "composer.lock" has been successfully created in /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0
Finished composerInstallBuildHook
Running phase: checkPhase
Executing composerInstallCheckHook
Setting COMPOSER_ROOT_VERSION to 0.16.0
Finished composerInstallCheckHook
Running phase: installPhase
Executing composerInstallInstallHook
Setting COMPOSER_ROOT_VERSION to 0.16.0
Setting some required environment variables for Composer...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Package operations: 12 installs, 0 updates, 0 removals
  - Installing psr/container (2.0.2): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/psr/container/2.0.2
  - Installing gacela-project/container (0.6.1): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/gacela-project/container/0.6.1
  - Installing gacela-project/gacela (1.9.0): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/gacela-project/gacela/1.9.0
  - Installing phpunit/php-timer (6.0.0): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/phpunit/php-timer/6.0.0
  - Installing symfony/polyfill-mbstring (v1.31.0): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/symfony/polyfill-mbstring/v1.31.0
  - Installing symfony/polyfill-intl-normalizer (v1.31.0): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/symfony/polyfill-intl-normalizer/v1.31.0
  - Installing symfony/polyfill-intl-grapheme (v1.31.0): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/symfony/polyfill-intl-grapheme/v1.31.0
  - Installing symfony/polyfill-ctype (v1.31.0): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/symfony/polyfill-ctype/v1.31.0
  - Installing symfony/string (v7.2.0): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/symfony/string/v7.2.0
  - Installing symfony/deprecation-contracts (v3.5.1): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/symfony/deprecation-contracts/v3.5.1
  - Installing symfony/service-contracts (v3.5.1): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/symfony/service-contracts/v3.5.1
  - Installing symfony/console (v7.2.0): Mirroring from /nix/store/0rp1kmf5gjgj5njl501p65awpz36gcqj-phel-composer-repository-0.16.0/symfony/console/v7.2.0
Package phpbench/dom is abandoned, you should avoid using it. No replacement was suggested.
Generating autoload files
11 packages you are using are looking for funding.
Use the `composer fund` command to find out more!
Creating symlink bin/phel...
Finished composerInstallInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0
checking for references to /build/ in /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0...
patching script interpreter paths in /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0
/nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/bin/phel: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/984l3766rj86khyvc38yhy0wx81qgdax-php-with-extensions-8.3.14/bin/php"
/nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/bin/gacela: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/984l3766rj86khyvc38yhy0wx81qgdax-php-with-extensions-8.3.14/bin/php"
/nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/bin/gacela: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/984l3766rj86khyvc38yhy0wx81qgdax-php-with-extensions-8.3.14/bin/php"
rewriting symlink /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/bin/phel to be relative to /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0
Running phase: installCheckPhase
Phel v0.16.0
/nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0
❯ ./result/bin/phel

Warning: mkdir(): Read-only file system in /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php on line 84

In AbstractPhpFileCache.php line 87:
                                                                                                                      
  Directory "/nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/bin/data/.cache" was not created  
                                                                                                                      


Warning: mkdir(): Read-only file system in /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php on line 84

Fatal error: Uncaught RuntimeException: Directory "/nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/bin/data/.cache" was not created in /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php:87
Stack trace:
#0 /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php(69): Gacela\Framework\ClassResolver\Cache\AbstractPhpFileCache->getAbsoluteCacheFilename()
#1 /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php(19): Gacela\Framework\ClassResolver\Cache\AbstractPhpFileCache->getExistingCache()
#2 /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolver/DocBlockResolverCache.php(38): Gacela\Framework\ClassResolver\Cache\AbstractPhpFileCache->__construct('/nix/store/vnyp...')
#3 /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolver/DocBlockResolver.php(52): Gacela\Framework\DocBlockResolver\DocBlockResolverCache::getCacheInstance()
#4 /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolver/DocBlockResolver.php(40): Gacela\Framework\DocBlockResolver\DocBlockResolver->getClassName('getFactory')
#5 /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolverAwareTrait.php(29): Gacela\Framework\DocBlockResolver\DocBlockResolver->getDocBlockResolvable('getFactory')
#6 /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/src/php/Console/Infrastructure/ConsoleBootstrap.php(25): Phel\Console\Infrastructure\ConsoleBootstrap->__call('getFactory', Array)
#7 /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/bin/phel(45): Phel\Console\Infrastructure\ConsoleBootstrap->run()
#8 /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/bin/phel(46): {closure}()
#9 {main}
  thrown in /nix/store/vnypz64siiwy1f5fwf4asfica4k5pgng-phel-0.16.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php on line 87
❯ GACELA_CACHE_DIR=/tmp ./result/bin/phel 
Phel v0.16.0

Usage:
  command [options] [arguments]

Options:
  -h, --help            Display help for the given command. When no command is given display help for the list command
      --silent          Do not output any message
  -q, --quiet           Only errors are displayed. All other output is suppressed
  -V, --version         Display this application version
      --ansi|--no-ansi  Force (or disable --no-ansi) ANSI output
  -n, --no-interaction  Do not ask any interactive question
  -v|vv|vvv, --verbose  Increase the verbosity of messages: 1 for normal output, 2 for more verbose output and 3 for debug

Available commands:
  build       [compile] Build the current project
  completion  Dump the shell completion script
  doc         Display the docs for any/all phel functions
  export      Export all definitions with the meta data `{:export true}` as PHP classes
  format      [fmt] Formats the given files
  help        Display help for a command
  list        List commands
  repl        Start a Repl
  run         Runs a script
  test        Tests the given files. If no filenames are provided all tests in the "tests" directory are executed
```

How about setting this directory to a default value? (e.g., `sys_get_temp_dir()`) by default in Gacela?
