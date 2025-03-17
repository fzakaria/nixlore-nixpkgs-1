From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #385012
Date: Mon, 17 Mar 2025 21:27:04 +0000
Message-ID: <390699.rc1999698314@nixpkgs.nixlore.dev>
In-Reply-To: <390699.rc1999689426@nixpkgs.nixlore.dev>
References: <390699@nixpkgs.nixlore.dev> <390699.rc1999689426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390699#discussion_r1999698314
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
> @@ -16,11 +16,12 @@ mkCoqDerivation {
> [...]
> -      { cases = [ (range "8.19" "8.20") (range "2.2" "2.3") ]; out = "2024.07.3"; }
> +      { cases = [ (range "8.19" "9.0") (range "2.2" "2.3") ]; out = "2025.02.0"; }
>        { cases = [ (isEq "8.18") (isEq "2.2") ]; out = "2024.07.2"; }
>      ] null;
>    releaseRev = v: "v${v}";
>  
> +  release."2025.02.0".sha256 = "sha256-Jlf0+VPuYWXdWyKHKHSp7h/HuCCp4VkcrgDAmh7pi5s=";
>    release."2024.07.3".sha256 = "sha256-n/X8d7ILuZ07l24Ij8TxbQzAG7E8kldWFcUI65W4r+c=";

Yes.
