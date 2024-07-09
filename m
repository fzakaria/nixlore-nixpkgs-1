From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 2.1.5 -> 2.2.0
Date: Tue, 09 Jul 2024 14:21:24 +0000
Message-ID: <324381.rc1670619695@nixpkgs.nixlore.dev>
In-Reply-To: <324381.patch.3f6b0d69560a@nixpkgs.nixlore.dev>
References: <324381@nixpkgs.nixlore.dev> <324381.patch.3f6b0d69560a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324381#discussion_r1670619695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/opam-shebangs.patch b/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
> @@ -128,4 +132,4 @@ index 00000000..3ea84e2d
>  +    stopNest
>  +}
>  +
> -+patchShebangs .
> ++patchShebangs .

```
patching file src/client/opamInitDefaults.ml
Hunk #1 succeeded at 42 with fuzz 2.
patching file src/state/opamScript.mli
patching file src/state/shellscripts/patch_shebangs.sh
patch unexpectedly ends in middle of line
patch: **** malformed patch at line 134:  
error: builder for '/nix/store/cxa7fsipq3h4cd6zq2vd0w1bggp6cwg7-opam-2.2.0.drv' failed with exit code 2;
```
