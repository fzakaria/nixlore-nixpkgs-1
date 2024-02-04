From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokey: init at 0.1.2-unstable-2023-11-16
Date: Sun, 04 Feb 2024 20:32:28 +0000
Message-ID: <286320.rc1477433978@nixpkgs.nixlore.dev>
In-Reply-To: <286320.rc1477425600@nixpkgs.nixlore.dev>
References: <286320@nixpkgs.nixlore.dev> <286320.rc1477425600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286320#discussion_r1477433978
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokey/package.nix b/pkgs/by-name/go/gokey/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +let
> +  version = "0.1.2-unstalbe-2023-11-16";
> +  pname = "gokey";
> +in buildGoModule {
> +  inherit pname version;
> +  src = fetchFromGitHub {
> +    owner = "cloudflare";
> +    repo = pname;

yes, I should have made it more clear
