From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hcp: init at 0.8.0
Date: Wed, 22 Jan 2025 09:07:47 +0000
Message-ID: <370162.rc1924955702@nixpkgs.nixlore.dev>
In-Reply-To: <370162.rc1921072557@nixpkgs.nixlore.dev>
References: <370162@nixpkgs.nixlore.dev> <370162.rc1921072557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370162#discussion_r1924955702
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildGoModule rec {
> +  pname = "hcp";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = pname;
> +    rev = "v${version}";

Yeah their two suggestions were exactly against current recommendations.
