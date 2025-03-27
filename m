From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalplatform: init at 2.4.0-unstable-2025-03-23
Date: Thu, 27 Mar 2025 22:52:16 +0000
Message-ID: <392260.rc2017692675@nixpkgs.nixlore.dev>
In-Reply-To: <392260.rc2017042154@nixpkgs.nixlore.dev>
References: <392260@nixpkgs.nixlore.dev> <392260.rc2017042154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392260#discussion_r2017692675
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalplatform/package.nix b/pkgs/by-name/gl/globalplatform/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  graphviz,
> +  openssl,
> +  cmocka,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "globalplatform";
> +  version = "2.4.0-unreleased";

Okay , thank you - I have adjusted the version.
