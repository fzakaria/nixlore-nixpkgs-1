From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn-local-agent: init at 0-unstable-2024-10-10
Date: Wed, 16 Oct 2024 18:39:37 +0000
Message-ID: <349048.rc1803621011@nixpkgs.nixlore.dev>
In-Reply-To: <349048.patch.71966a76641a@nixpkgs.nixlore.dev>
References: <349048@nixpkgs.nixlore.dev> <349048.patch.71966a76641a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349048#discussion_r1803621011
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn-local-agent/package.nix b/pkgs/by-name/pr/proton-vpn-local-agent/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  python3,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "proton-vpn-local-agent";
> +  version = "unstable-20241010";

Ah, one last thing, please prefer the "standard" unstable version notation:

https://github.com/NixOS/nixpkgs/blob/6ae5c7581c172bf21b0998d3a6ad187d94b688bf/pkgs/README.md#versioning
