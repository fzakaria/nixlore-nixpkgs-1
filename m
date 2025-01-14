From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemctl-tui: 0.3.8 -> 0.3.9
Date: Tue, 14 Jan 2025 07:07:41 +0000
Message-ID: <373651.rc1914343244@nixpkgs.nixlore.dev>
In-Reply-To: <373651.rc1914339731@nixpkgs.nixlore.dev>
References: <373651@nixpkgs.nixlore.dev> <373651.rc1914339731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373651#discussion_r1914343244
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemctl-tui/package.nix b/pkgs/by-name/sy/systemctl-tui/package.nix
> @@ -1,30 +1,32 @@
> [...]
>  
> -  src = fetchCrate {
> -    inherit pname version;
> -    hash = "sha256-i2PKSvjsrITLp3a3EgfFF3IR464mkkDnh8ITLO+o0hU=";
> +  src = fetchFromGitHub {
> +    owner = "rgwood";
> +    repo = "systemctl-tui";
> +    rev = "v${version}";

Fixed, thanks for spotting it :)
