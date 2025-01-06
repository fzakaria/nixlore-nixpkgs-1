From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Mon, 06 Jan 2025 00:58:22 +0000
Message-ID: <370450.rc1903388893@nixpkgs.nixlore.dev>
In-Reply-To: <370450.patch.99947385e7c2@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.patch.99947385e7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1903388893
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -64,25 +123,38 @@ buildGoModule rec {
> [...]
> +      agpl3Only
> +      asl20
> +    ];
> +    maintainers = with maintainers; [
> +      ryantm
> +      numinit
> +      kranzes
> +      mgdelacroix

Feel free to add yourself as a maintainer if you'd like!
