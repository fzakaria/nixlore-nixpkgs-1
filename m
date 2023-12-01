From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unreferenced patch files
Date: Fri, 01 Dec 2023 05:02:54 +0000
Message-ID: <271362.rc1411610889@nixpkgs.nixlore.dev>
In-Reply-To: <271362@nixpkgs.nixlore.dev>
References: <271362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271362#discussion_r1411610889
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.5.2.patch b/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.5.2.patch

I think this is being used

```
  … while evaluating derivation 'godot3-mono-glue-3.5.2'
         whose name attribute is located at /home/kirillvr/.cache/nixpkgs-review/pr-271362/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'patches' of derivation 'godot3-mono-glue-3.5.2'

         at /home/kirillvr/.cache/nixpkgs-review/pr-271362/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:460:14:

          459|
          460|       inherit patches;
             |              ^
          461|

       error: getting status of '/home/kirillvr/.cache/nixpkgs-review/pr-271362/nixpkgs/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.5.2.patch': No such file or directory
```
