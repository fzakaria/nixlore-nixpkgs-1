From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] rzls: init at 9.0.0-preview.25052.3
Date: Thu, 06 Feb 2025 19:24:47 +0000
Message-ID: <379827.rc1945299210@nixpkgs.nixlore.dev>
In-Reply-To: <379827.patch.426474a10f1b@nixpkgs.nixlore.dev>
References: <379827@nixpkgs.nixlore.dev> <379827.patch.426474a10f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379827#discussion_r1945299210
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22576,6 +22583,11 @@
>      githubId = 9870613;
>      name = "Hubert Mühlhans";
>    };
> +  tris203 = {
> +    email = "admin@snappeh.com";

This is missing the `name` attribute
