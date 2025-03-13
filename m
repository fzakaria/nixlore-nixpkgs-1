From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_svt-av1-psy:_2.3.0_=E2=86=92_2.3.0-B-unstable-2?= =?utf-8?q?025-02-02;_provide_update_script?=
Date: Thu, 13 Mar 2025 18:36:38 +0000
Message-ID: <389589.rc1994115875@nixpkgs.nixlore.dev>
In-Reply-To: <389589.patch.1c5fabce1a4c@nixpkgs.nixlore.dev>
References: <389589@nixpkgs.nixlore.dev> <389589.patch.1c5fabce1a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389589#discussion_r1994115875
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svt-av1-psy/package.nix b/pkgs/by-name/sv/svt-av1-psy/package.nix
> @@ -5,17 +5,18 @@
> [...]
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "svt-av1-psy";
> -  version = "2.3.0";
> +  version = "2.3.0-B-unstable-2025-02-02";
>  
>    src = fetchFromGitHub {
>      owner = "gianni-rosato";

```suggestion
    owner = "psy-ex";
```
