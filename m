From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: az ml (azure-cli-extension ml)
Date: Fri, 24 Jan 2025 19:11:00 +0000
Message-ID: <376459.c2613210593@nixpkgs.nixlore.dev>
In-Reply-To: <376459@nixpkgs.nixlore.dev>
References: <376459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376459#issuecomment-2613210593
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen , I apologise to bothering you, but how do I use the script to add new extensions? I'm getting this error:

```console
$ python extensions-tool.py --cli-version=2.68.0 --extension ml --no-commit
[2025-01-24 16:09:55] [    INFO] --- using index cache from /home/h/.cache/azure-cli-extensions-tool/index.json (extensions-tool.py:83)
[2025-01-24 16:09:55] [    INFO] --- updating extension: ml (extensions-tool.py:352)
[2025-01-24 16:09:55] [ WARNING] --- ip-group 0.1.1 does not have azext.minCliCoreVersion (extensions-tool.py:140)
[2025-01-24 16:09:55] [ WARNING] --- log-analytics 0.1.4 does not have azext.minCliCoreVersion (extensions-tool.py:140)
[2025-01-24 16:09:55] [ WARNING] --- log-analytics 0.2.0 does not have azext.minCliCoreVersion (extensions-tool.py:140)
[2025-01-24 16:09:55] [ WARNING] --- managementpartner 0.1.2 does not have azext.minCliCoreVersion (extensions-tool.py:140)
[2025-01-24 16:09:55] [ WARNING] --- mixed-reality 0.0.1 does not have azext.minCliCoreVersion (extensions-tool.py:140)
error:
       … while calling the 'unsafeGetAttrPos' builtin
         at «string»:1:23:
            1| with import ./. { }; (builtins.unsafeGetAttrPos "version" azure-cli-extensions.ml)
             |                       ^

       … while calling the 'import' builtin
         at «string»:1:6:
            1| with import ./. { }; (builtins.unsafeGetAttrPos "version" azure-cli-extensions.ml)
             |      ^

       error: opening file '/home/h/projects/nixpkgs/pkgs/by-name/az/azure-cli/default.nix': No such file or directory
[2025-01-24 16:09:55] [   ERROR] --- failed to unsafeGetAttrPos: Command '['nix-instantiate', '--eval', '--strict', '--json', '-E', 'with import ./. { }; (builtins.unsafeGetAttrPos "version" azure-cli-extensions.ml)']' returned non-zero exit status 1. (extensions-tool.py:264)
[2025-01-24 16:09:55] [   ERROR] --- no position for attribute 'version' found on attribute path ml (extensions-tool.py:370)
```
