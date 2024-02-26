From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-unseal: init at 0.5.1
Date: Mon, 26 Feb 2024 19:16:53 +0000
Message-ID: <289855.rc1503171306@nixpkgs.nixlore.dev>
In-Reply-To: <289855.patch.dce1f4888be5@nixpkgs.nixlore.dev>
References: <289855@nixpkgs.nixlore.dev> <289855.patch.dce1f4888be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289855#discussion_r1503171306
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vault-unseal/package.nix b/pkgs/by-name/va/vault-unseal/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "vault-unseal";
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "lrstanley";
> +    repo = pname;

I think it's better to hard code the repo name here again. At least I see it being done quite often in clean up MR's
