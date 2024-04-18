From: "eriedaberrie" <eriedaberrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncyomi: init at 1.1.1
Date: Thu, 18 Apr 2024 21:22:12 +0000
Message-ID: <304470.rc1571398849@nixpkgs.nixlore.dev>
In-Reply-To: <304470.rc1571007920@nixpkgs.nixlore.dev>
References: <304470@nixpkgs.nixlore.dev> <304470.rc1571007920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304470#discussion_r1571398849
X-GitHub-Login: eriedaberrie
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

In my original PR I was advised to add it to be explicit.
