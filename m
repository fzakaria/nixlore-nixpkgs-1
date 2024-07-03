From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gaphor: 2.8.2 -> 2.25.1; better-exceptions: init at 0.3.3
Date: Wed, 03 Jul 2024 20:46:31 +0000
Message-ID: <322887.rc1664772907@nixpkgs.nixlore.dev>
In-Reply-To: <322887.patch.a36d2885e975@nixpkgs.nixlore.dev>
References: <322887@nixpkgs.nixlore.dev> <322887.patch.a36d2885e975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322887#discussion_r1664772907
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -1,52 +1,66 @@
> [...]
> +  version = "2.25.1";
>  
>    format = "pyproject";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-+qqsSLjdY2I19fxdfkOEQ9DhTTHccUDll4O5yqtLiz0=";
> +    sha256 = "sha256-9PNgU1/9RL6QXba0gn4zHCAtSV3iY0HOY1Rf6bkyzxY=";

same as previous
