From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antifennel: init at 0.3.1
Date: Thu, 12 Jun 2025 03:41:54 +0000
Message-ID: <411023.rc2141628213@nixpkgs.nixlore.dev>
In-Reply-To: <411023.patch.509a0e8a81ce@nixpkgs.nixlore.dev>
References: <411023@nixpkgs.nixlore.dev> <411023.patch.509a0e8a81ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411023#discussion_r2141628213
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antifennel/package.nix b/pkgs/by-name/an/antifennel/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pandoc,
> +  fennel-ls,
> +  fetchFromSourcehut,
> +  ...
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "antifennel";
> +  version = "0.3.1";

Why would I add unstable?

This will be on stable eventually as well, most programs in nixpkgs I see simply specify the number, and the original repo doesnt mention that anywhere either?

I dont understand this suggestion.
