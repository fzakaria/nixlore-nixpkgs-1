From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxydetox: init at 0.12.0
Date: Sat, 14 Jun 2025 19:03:00 +0000
Message-ID: <409479.rc2147166159@nixpkgs.nixlore.dev>
In-Reply-To: <409479.rc2147152740@nixpkgs.nixlore.dev>
References: <409479@nixpkgs.nixlore.dev> <409479.rc2147152740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409479#discussion_r2147166159
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxydetox/package.nix b/pkgs/by-name/pr/proxydetox/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "proxydetox";
> +  version = "0.11.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "kiron1";
> +    repo = pname;

Ok, I see, thank you.
