From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.34.0 -> 0.35.3
Date: Wed, 04 Dec 2024 06:52:51 +0000
Message-ID: <356864.rc1868809177@nixpkgs.nixlore.dev>
In-Reply-To: <356864.patch.3505d1484aab@nixpkgs.nixlore.dev>
References: <356864@nixpkgs.nixlore.dev> <356864.patch.3505d1484aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356864#discussion_r1868809177
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbound/package.nix b/pkgs/by-name/up/upbound/package.nix
> @@ -1,32 +1,78 @@
> [...]
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
>    ];
> 
> -  meta = with lib; {
> -    description =
> -      "CLI for interacting with Upbound Cloud, Upbound Enterprise, and Universal Crossplane (UXP)";
> +  system = system;

Using `inherit` would be more idiomatic here
