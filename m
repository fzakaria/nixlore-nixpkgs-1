From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mattermost:_9.5.5_=E2=86=92_9.5.6?=
Date: Wed, 05 Jun 2024 01:51:00 +0000
Message-ID: <317284.rc1626821544@nixpkgs.nixlore.dev>
In-Reply-To: <317284.patch.8f596b058501@nixpkgs.nixlore.dev>
References: <317284@nixpkgs.nixlore.dev> <317284.patch.8f596b058501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317284#discussion_r1626821544
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -34,7 +34,7 @@ buildGoModule rec {
>  
>    webapp = fetchurl {
>      url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-amd64.tar.gz";
> -    hash = "sha256-tgds8eTBeisuJcLgtx6zOiFUcVL1oU0LLbPqmh4SQUU=";
> +    hash = "sha256-ZlvO/7kdMopIHBDdFp6wSQCR+NobGdDC6PcVd1iG16E=";
>    };
>  
>    vendorHash = "sha256-TJCtgNf56A1U0EbV5gXjTro+YudVBRWiSZoBC3nJxnE=";

Did this change if you blank it out? (Assumedly not)
