From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcdiag: init at 0.5.5
Date: Tue, 07 Jan 2025 15:53:33 +0000
Message-ID: <371689.rc1905668704@nixpkgs.nixlore.dev>
In-Reply-To: <371689.rc1905638171@nixpkgs.nixlore.dev>
References: <371689@nixpkgs.nixlore.dev> <371689.rc1905638171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371689#discussion_r1905668704
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcdiag/package.nix b/pkgs/by-name/hc/hcdiag/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "hcdiag";
> +  version = "0.5.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = pname;

Why not share pname and hcdiag?
