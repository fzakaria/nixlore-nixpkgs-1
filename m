From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvlens: init at 0.5.1
Date: Tue, 09 Jan 2024 11:52:44 +0000
Message-ID: <279499.rc1445994714@nixpkgs.nixlore.dev>
In-Reply-To: <279499.patch.bbd978449e10@nixpkgs.nixlore.dev>
References: <279499@nixpkgs.nixlore.dev> <279499.patch.bbd978449e10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279499#discussion_r1445994714
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csvlens/package.nix b/pkgs/by-name/cs/csvlens/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "csvlens";
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "YS-L";
> +    repo = "csvlens";
> +    rev = "refs/tags/v${version}";

It seems like dropping `refs/tags` also works here. Was wondering if there's any consensus about using one over the other.
