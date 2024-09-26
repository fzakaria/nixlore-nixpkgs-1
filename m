From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] light: fetch source from gitlab
Date: Thu, 26 Sep 2024 23:07:56 +0000
Message-ID: <344563.rc1777830116@nixpkgs.nixlore.dev>
In-Reply-To: <344563.patch.7edefa553108@nixpkgs.nixlore.dev>
References: <344563@nixpkgs.nixlore.dev> <344563.patch.7edefa553108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344563#discussion_r1777830116
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/light/default.nix b/pkgs/os-specific/linux/light/default.nix
> @@ -1,13 +1,20 @@
> [...]
>      repo = "light";
> -    rev = "v${version}";
> -    sha256 = "1a70zcf88ifsnwll486aicjnh48zisdf8f7vi34ihw61kdadsq9s";
> +    rev = "2a54078cbe3814105ee4f565f451b1b5947fbde0";
> +    hash = "sha256-OmHdVJvBcBjJiPs45JqOHxFoJYvKIEIpt9pFhBz74Kg=";
>    };
>  
>    patches = [

Remove the relevant patch as well as this is essentially a no-op given that the repo is no longer existing. Or of course, find a suitable replacement.
