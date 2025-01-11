From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpdocumentor: switch to buildComposerProject2
Date: Sat, 11 Jan 2025 17:14:24 +0000
Message-ID: <372759.c2585345896@nixpkgs.nixlore.dev>
In-Reply-To: <372759@nixpkgs.nixlore.dev>
References: <372759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372759#issuecomment-2585345896
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master branch:

```
❯ nix build .#phpdocumentor -L 
phpdocumentor> Running phase: unpackPhase
phpdocumentor> unpacking source archive /nix/store/30ryfv45bmdj5nc3xbqfdrgb41wgdvr7-source
phpdocumentor> source root is source
phpdocumentor> Running phase: patchPhase
phpdocumentor> Running phase: updateAutotoolsGnuConfigScriptsPhase
phpdocumentor> Running phase: configurePhase
phpdocumentor> Executing composerInstallConfigureHook
phpdocumentor> Setting COMPOSER_ROOT_VERSION to 3.6.0
phpdocumentor> Finished composerInstallConfigureHook
phpdocumentor> Running phase: buildPhase
phpdocumentor> Executing composerInstallBuildHook
phpdocumentor> Finished composerInstallBuildHook
phpdocumentor> Running phase: checkPhase
phpdocumentor> Executing composerInstallCheckHook
phpdocumentor> Finished composerInstallCheckHook
phpdocumentor> Running phase: installPhase
phpdocumentor> Executing composerInstallInstallHook
phpdocumentor> Creating symlink bin/phpdoc...
phpdocumentor> Creating symlink bin/phpdoc.php...
phpdocumentor> Finished composerInstallInstallHook
phpdocumentor> Running phase: fixupPhase
phpdocumentor> shrinking RPATHs of ELF executables and libraries in /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0
phpdocumentor> shrinking /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/bin/phpdoc
phpdocumentor> checking for references to /build/ in /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0...
phpdocumentor> patching script interpreter paths in /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/bin/phpdoc: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/bin/yaml-lint: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/bin/githubaction: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/bin/phpdoc.php: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/tools/box: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/vendor/symfony/yaml/Resources/bin/yaml-lint: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/vendor/nikic/php-parser/bin/php-parse: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> rewriting symlink /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/bin/phpdoc.php to be relative to /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0
phpdocumentor> rewriting symlink /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/bin/.phpdoc-wrapped to be relative to /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0
❯ nix build .#phpdocumentor -L --rebuild
phpdocumentor> Running phase: unpackPhase
phpdocumentor> unpacking source archive /nix/store/30ryfv45bmdj5nc3xbqfdrgb41wgdvr7-source
phpdocumentor> source root is source
phpdocumentor> Running phase: patchPhase
phpdocumentor> Running phase: updateAutotoolsGnuConfigScriptsPhase
phpdocumentor> Running phase: configurePhase
phpdocumentor> Executing composerInstallConfigureHook
phpdocumentor> Setting COMPOSER_ROOT_VERSION to 3.6.0
phpdocumentor> Finished composerInstallConfigureHook
phpdocumentor> Running phase: buildPhase
phpdocumentor> Executing composerInstallBuildHook
phpdocumentor> Finished composerInstallBuildHook
phpdocumentor> Running phase: checkPhase
phpdocumentor> Executing composerInstallCheckHook
phpdocumentor> Finished composerInstallCheckHook
phpdocumentor> Running phase: installPhase
phpdocumentor> Executing composerInstallInstallHook
phpdocumentor> Creating symlink bin/phpdoc...
phpdocumentor> Creating symlink bin/phpdoc.php...
phpdocumentor> Finished composerInstallInstallHook
phpdocumentor> Running phase: fixupPhase
phpdocumentor> shrinking RPATHs of ELF executables and libraries in /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0
phpdocumentor> shrinking /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/bin/phpdoc
phpdocumentor> checking for references to /build/ in /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0...
phpdocumentor> patching script interpreter paths in /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/bin/phpdoc: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/bin/yaml-lint: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/bin/githubaction: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/bin/phpdoc.php: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/tools/box: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/vendor/symfony/yaml/Resources/bin/yaml-lint: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/share/php/phpdocumentor/vendor/nikic/php-parser/bin/php-parse: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php"
phpdocumentor> rewriting symlink /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/bin/phpdoc.php to be relative to /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0
phpdocumentor> rewriting symlink /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0/bin/.phpdoc-wrapped to be relative to /nix/store/j4f49345qfiplh7slr820b1z90k89l7c-phpdocumentor-3.6.0
~/C/N/nixpkgs > (~ (no description set) mnpztn 3ecbc) ❯   
```

Going to submit the hash change PR now.
