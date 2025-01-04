From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chameleonultragui: init at 1.1.1
Date: Sat, 04 Jan 2025 16:31:02 +0000
Message-ID: <368979.rc1903122436@nixpkgs.nixlore.dev>
In-Reply-To: <368979.patch.b11169ff746b@nixpkgs.nixlore.dev>
References: <368979@nixpkgs.nixlore.dev> <368979.patch.b11169ff746b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368979#discussion_r1903122436
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleonultragui/package.nix b/pkgs/by-name/ch/chameleonultragui/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  fetchFromGitHub,
> +  gtk3,
> +  zenity,
> +}:
> +
> +flutter327.buildFlutterApplication rec {
> +  pname = "chameleonultragui";
> +  version = "1.1.1";

Where does this version come from?

This should use an unstable version with date instead, I guess.
