From: "Briaoeuidhtns" <Briaoeuidhtns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chameleonultragui: init at 1.1.1
Date: Mon, 06 Jan 2025 14:19:53 +0000
Message-ID: <368979.rc1904208784@nixpkgs.nixlore.dev>
In-Reply-To: <368979.rc1903122436@nixpkgs.nixlore.dev>
References: <368979@nixpkgs.nixlore.dev> <368979.rc1903122436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368979#discussion_r1904208784
X-GitHub-Login: Briaoeuidhtns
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

I chose the newest rev that bumped the version number since they don't tag releases. Is just marking as unstable and using the latest preferable instead?
