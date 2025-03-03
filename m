From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.acme: update dependencies
Date: Mon, 03 Mar 2025 18:17:38 +0000
Message-ID: <384426.rc1977968716@nixpkgs.nixlore.dev>
In-Reply-To: <384426.patch.16d2a43b3c56@nixpkgs.nixlore.dev>
References: <384426@nixpkgs.nixlore.dev> <384426.patch.16d2a43b3c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384426#discussion_r1977968716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/acme/default.nix b/pkgs/development/python-modules/acme/default.nix
> @@ -2,43 +2,38 @@
> [...]
>      pyopenssl
>      pyrfc3339
>      pytz
>      requests
> -    requests-toolbelt
> -    six
> -    werkzeug
> -    ndg-httpsclient

Thanks for cleaning this up 👍🏼 4 packages less on my system
