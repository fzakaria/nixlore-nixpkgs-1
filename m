From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chameleonultragui: init at 1.1.1
Date: Mon, 06 Jan 2025 18:07:01 +0000
Message-ID: <368979.rc1904473973@nixpkgs.nixlore.dev>
In-Reply-To: <368979.rc1903122436@nixpkgs.nixlore.dev>
References: <368979@nixpkgs.nixlore.dev> <368979.rc1903122436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368979#discussion_r1904473973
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

Since there isn't a fixed tag, we can't really say *this* is the version's commit. How would you reference to the commit before that? Probably "1.1.1" as well.

Common convention is to add the `-unstable-xx` suffix to it. This also allows the update scripts / r-ryantm to do the right thing and update this to a new revision eventually.
