From: "bitscoper" <bitscoper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: platformio-core
Date: Thu, 03 Apr 2025 09:07:52 +0000
Message-ID: <395709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395709
X-GitHub-Login: bitscoper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Try to build `pkgs.platformio` or `pkgs.platformio-core`.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
building Nix...
building the system configuration...
error:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/default.nix:1:277:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35709:
       … while calling the 'head' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35876:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27792:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27883:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:9100:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37175:
       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38592:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38612:
       … while evaluating the attribute 'values'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38399:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38225:
       … while calling the 'any' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38228:
       … while evaluating the attribute 'values'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:42318:
       … while calling the 'concatMap' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:42327:
       … while calling the 'concatMap' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37799:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37821:
       … while calling the 'map' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37834:
       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37985:
       … while calling 'dischargeProperties'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:40910:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:40919:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:26321:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:2811:
       … while calling 'showWarnings'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:1:17367:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:1:17372:
       … while calling 'foldr'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:1:2016:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:1:2145:
       … while calling 'fold''
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:1:2069:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:2065:
       … while calling 'mkDerivation'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:65:5:
           64|   mkDerivation =
           65|     fnOrAttrs:
             |     ^
           66|     if builtins.isFunction fnOrAttrs then

       … while evaluating a branch condition
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:66:5:
           65|     fnOrAttrs:
           66|     if builtins.isFunction fnOrAttrs then
             |     ^
           67|       makeDerivationExtensible fnOrAttrs

       … while calling the 'isFunction' builtin
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:66:8:
           65|     fnOrAttrs:
           66|     if builtins.isFunction fnOrAttrs then
             |        ^
           67|       makeDerivationExtensible fnOrAttrs

       … in the right operand of the update (//) operator
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:2473:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:2476:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27792:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27883:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:9100:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37175:
       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating the attribute 'mergedValue'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38592:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38698:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:27687:
       … while calling the 'mapAttrs' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:27709:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:27754:
       … while calling 'filterAttrs'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:16133:
       … while calling the 'removeAttrs' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:16138:
       … while calling the 'filter' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:16155:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:16163:
       … in the argument of the not operator
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:16170:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:16170:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:27770:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:16180:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:27826:
       … while evaluating the attribute 'optionalValue'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:39296:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:39312:
       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activatable-system.nix':

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37985:
       … while calling 'dischargeProperties'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:40910:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:40919:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:25697:
       … while evaluating the attribute 'system.activationScripts.script'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:4628:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:4637:
       … while calling 'systemActivationScript'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:468:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:1729:
       … while calling 'textClosureMap'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:1:4424:
       … while calling the 'concatStringsSep' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:1:4435:
       … while calling 'id'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:1:467:
       … while evaluating the attribute 'text'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:175:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:263:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27792:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27883:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:9100:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37175:
       … while evaluating the option `system.activationScripts.etc.text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc-activation.nix':

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37985:
       … while calling 'dischargeProperties'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:40910:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:40919:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:26321:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc-activation.nix:1:217:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35709:
       … while calling the 'head' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35876:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:27155:
       … while evaluating the attribute 'optionalValue.value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:39296:
       (9 duplicate frames omitted)

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix':

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37985:
       … while calling 'dischargeProperties'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:40910:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:40919:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:25697:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:6640:
       … while calling 'atDepth'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:6584:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:26321:
       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'etc'
         whose name attribute is located at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:438:13

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1474:
       … while calling 'concatMapStringsSep'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:3662:
       … while calling the 'concatStringsSep' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:3672:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1515:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1535:
       … while calling 'concatMapStringsSep'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:3662:
       … while calling the 'concatStringsSep' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:3672:
       … while calling 'escapeShellArg'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:22087:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:22140:
       … while calling the 'match' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:22143:
       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:22115:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1663:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27792:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27883:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:9100:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37175:
       … while evaluating the option `environment.etc.dbus-1.source':

       … while evaluating the attribute 'mergedValue'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38592:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38638:
       … while calling the 'all' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38641:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38646:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38651:
       … while calling 'check'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:22489:
       … in the right operand of the AND (&&) operator
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:23008:
       … in the right operand of the OR (||) operator
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:23029:
       … while calling the 'substring' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:22634:
       … while calling the 'toString' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:22658:
       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'dbus-1'
         whose name attribute is located at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:438:13

       … while evaluating attribute 'serviceDirectories' of derivation 'dbus-1'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/development/libraries/dbus/make-dbus-conf.nix:19:13:
           18|   {
           19|     inherit serviceDirectories suidHelper apparmor;
             |             ^
           20|     preferLocalBuild = true;

       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:23428:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:39332:
       (11 duplicate frames omitted)

       … while evaluating derivation 'system-path'
         whose name attribute is located at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:438:13

       … while evaluating attribute 'passAsFile' of derivation 'system-path'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       … while evaluating the attribute 'passAsFile'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/buildenv/default.nix:113:9:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |         ^
          114|       }

       … while evaluating a branch condition
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/buildenv/default.nix:113:22:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                      ^
          114|       }

       … in the argument of the not operator
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'lessThan' builtin
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'stringLength' builtin
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/buildenv/default.nix:113:25:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                         ^
          114|       }

       … while calling the 'toJSON' builtin
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/buildenv/default.nix:108:16:
          107|           ;
          108|         pkgs = builtins.toJSON chosenOutputs;
             |                ^
          109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 297

       … while evaluating attribute 'paths'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the derivation attribute 'name'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:438:13:
          437|           // (optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          438|             name =
             |             ^
          439|               let

       … while evaluating the `name` attribute passed to builtins.derivationStrict

       … from call site
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:456:15:
          455|               in
          456|               lib.strings.sanitizeDerivationName (
             |               ^
          457|                 if attrs ? name then

       … while calling anonymous lambda
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/strings.nix:2743:5:
         2742|     in
         2743|     string:
             |     ^
         2744|     # First detect the common case of already valid strings, to speed those up

       … while evaluating a branch condition
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/strings.nix:2745:5:
         2744|     # First detect the common case of already valid strings, to speed those up
         2745|     if stringLength string <= 207 && okRegex string != null then
             |     ^
         2746|       unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/strings.nix:2745:35:
         2744|     # First detect the common case of already valid strings, to speed those up
         2745|     if stringLength string <= 207 && okRegex string != null then
             |                                   ^
         2746|       unsafeDiscardStringContext string

       … in the argument of the not operator
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/strings.nix:2745:28:
         2744|     # First detect the common case of already valid strings, to speed those up
         2745|     if stringLength string <= 207 && okRegex string != null then
             |                            ^
         2746|       unsafeDiscardStringContext string

       … while calling the 'lessThan' builtin
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/strings.nix:2745:28:
         2744|     # First detect the common case of already valid strings, to speed those up
         2745|     if stringLength string <= 207 && okRegex string != null then
             |                            ^
         2746|       unsafeDiscardStringContext string

       … while calling the 'stringLength' builtin
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/strings.nix:2745:8:
         2744|     # First detect the common case of already valid strings, to speed those up
         2745|     if stringLength string <= 207 && okRegex string != null then
             |        ^
         2746|       unsafeDiscardStringContext string

       … while evaluating the attribute 'name'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/build-support/trivial-builders/default.nix:80:30:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                              ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/development/embedded/platformio/default.nix:7:23:
            6|   self = {
            7|     platformio-core = python3Packages.callPackage ./core.nix { };
             |                       ^
            8|

       … while calling 'callPackageWith'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/customisation.nix:240:19:
          239|   callPackageWith =
          240|     autoArgs: fn: args:
             |                   ^
          241|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … from call site
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/trivial.nix:989:5:
          988|     # TODO: Should we add call-time "type" checking like built in?
          989|     __functor = self: f;
             |     ^
          990|     __functionArgs = args;

       … while calling anonymous lambda
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/customisation.nix:161:7:
          160|     mirrorArgs (
          161|       origArgs:
             |       ^
          162|       let

       … while evaluating a branch condition
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       … while calling the 'isAttrs' builtin
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/customisation.nix:173:10:
          172|       in
          173|       if isAttrs result then
             |          ^
          174|         result

       … from call site
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/customisation.nix:163:18:
          162|       let
          163|         result = f origArgs;
             |                  ^
          164|

       … while calling anonymous lambda
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/development/embedded/platformio/core.nix:1:1:
            1| {
             | ^
            2|   lib,

       … from call site
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/development/embedded/platformio/core.nix:12:1:
           11|
           12| with python3Packages;
             | ^
           13| buildPythonApplication rec {

       … while calling anonymous lambda
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:28:10:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |          ^
           29|     ) aliases;

       … from call site
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:28:17:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                 ^
           29|     ) aliases;

       … while calling 'removeDistribute'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:17:22:
           16|   # sets from building on Hydra.
           17|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                      ^
           18|

       … while evaluating a branch condition
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:17:29:
           16|   # sets from building on Hydra.
           17|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                             ^
           18|

       … from call site
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:17:32:
           16|   # sets from building on Hydra.
           17|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                                ^
           18|

       … while calling 'isDerivation'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/lib/attrsets.nix:1251:18:
         1250|   */
         1251|   isDerivation = value: value.type or null == "derivation";
             |                  ^
         1252|

       … from call site
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:28:35:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                                   ^
           29|     ) aliases;

       … while calling 'removeRecurseForDerivations'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:9:5:
            8|   removeRecurseForDerivations =
            9|     alias:
             |     ^
           10|     if alias.recurseForDerivations or false then

       … while evaluating a branch condition
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:10:5:
            9|     alias:
           10|     if alias.recurseForDerivations or false then
             |     ^
           11|       lib.removeAttrs alias [ "recurseForDerivations" ]

       … from call site
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:28:64:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                                                                ^
           29|     ) aliases;

       … while calling 'checkInPkgs'
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:22:8:
           21|   checkInPkgs =
           22|     n: alias:
             |        ^
           23|     if builtins.hasAttr n super then throw "Alias ${n} is still in python-packages.nix" else alias;

       … while calling the 'throw' builtin
         at /nix/store/fg3jgw3408zbjq50z49lhllrch4m8rxf-nixos/nixos/pkgs/top-level/python-aliases.nix:40:21:
           39|   python27Packages = throw "do not use python27Packages when building Python packages, specify each used package as a separate argument"; # do not remove
           40|   python3Packages = throw "do not use python3Packages when building Python packages, specify each used package as a separate argument"; # do not remove
             |                     ^
           41|   python39Packages = throw "do not use python39Packages when building Python packages, specify each used package as a separate argument"; # do not remove

       error: do not use python3Packages when building Python packages, specify each used package as a separate argument
```
### Additional context

_No response_

### System metadata

 - System: `"x86_64-linux"`
 - Host OS: `Linux 6.13.7-zen1, NixOS, 25.05 (Warbler), 25.05pre778048.2c8d3f48d339`
 - Multi-User?: `yes`
 - Sandbox: `yes`
 - Version: `nix-env (Nix) 2.24.13`
 - Channels (root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@mog and @makefu

---

**Note for Maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395709
