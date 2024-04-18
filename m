From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncyomi: init at 1.1.1
Date: Thu, 18 Apr 2024 15:49:39 +0000
Message-ID: <304470.rc1571007920@nixpkgs.nixlore.dev>
In-Reply-To: <304470.patch.94e7afa70acd@nixpkgs.nixlore.dev>
References: <304470@nixpkgs.nixlore.dev> <304470.patch.94e7afa70acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304470#discussion_r1571007920
X-GitHub-Login: RossComputerGuy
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

You do not need to specify `refs/tags/` for it to pull a tag.
