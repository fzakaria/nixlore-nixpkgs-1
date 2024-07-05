From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncyomi: init at 1.1.1
Date: Fri, 05 Jul 2024 05:50:57 +0000
Message-ID: <304470.rc1666339578@nixpkgs.nixlore.dev>
In-Reply-To: <304470.rc1571007920@nixpkgs.nixlore.dev>
References: <304470@nixpkgs.nixlore.dev> <304470.rc1571007920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304470#discussion_r1666339578
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +buildGoModule rec {
> +  pname = "syncyomi";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "SyncYomi";
> +    repo = "SyncYomi";
> +    rev = "refs/tags/v${version}";

@RossComputerGuy `fetchFromGitHub` does not figure anything, github itself does. and this avoids ambiguity when there are identically named tags and branches, for example.
