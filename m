From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faircamp: 1.0.0 -> 1.1.1
Date: Sat, 25 Jan 2025 12:16:48 +0000
Message-ID: <376369.rc1929532673@nixpkgs.nixlore.dev>
In-Reply-To: <376369.patch.9b017244d2af@nixpkgs.nixlore.dev>
References: <376369@nixpkgs.nixlore.dev> <376369.patch.9b017244d2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376369#discussion_r1929532673
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faircamp/package.nix b/pkgs/by-name/fa/faircamp/package.nix
> @@ -17,14 +17,14 @@
> [...]
>      owner = "simonrepp";
>      repo = "faircamp";
>      rev = version;
> -    hash = "sha256-Pdt3HjjM4lR6CW3T10eMCvZWV29rbspGKHV7yEUA2U0=";
> +    hash = "sha256-+xkCRbbRXsG1ZOS8VVj0gi60kxcM8LmNRx1XeJ7Xtlw=";
>    };
>  
>    cargoLock = {

Could you use fetchCargoVendor? See https://github.com/NixOS/nixpkgs/pull/349360
