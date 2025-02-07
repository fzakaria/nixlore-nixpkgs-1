From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memogram: init at 0.2.2
Date: Fri, 07 Feb 2025 22:44:01 +0000
Message-ID: <379792.rc1947287595@nixpkgs.nixlore.dev>
In-Reply-To: <379792.patch.98cc4354ee8d@nixpkgs.nixlore.dev>
References: <379792@nixpkgs.nixlore.dev> <379792.patch.98cc4354ee8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379792#discussion_r1947287595
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memogram/package.nix b/pkgs/by-name/me/memogram/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorHash = "sha256-BDGA7GpXS3/esBvb3+rC8ZgtER2OgBJ1bHZ6AHP/i4s=";
> +
> +  subPackages = [ "bin/memogram" ];
> +
> +  meta = {
> +    description = "Easy to use integration service for syncing messages and images from a Telegram bot into your Memos";
> +    homepage = "https://github.com/usememos/telegram-integration";
> +    license = lib.licenses.mit;

add changelog?
