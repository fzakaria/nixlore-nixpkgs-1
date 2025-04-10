From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.plotly: 5.24.1 -> 6.0.1
Date: Thu, 10 Apr 2025 21:52:04 +0000
Message-ID: <397787.rc2038390947@nixpkgs.nixlore.dev>
In-Reply-To: <397787.rc2038162786@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev> <397787.rc2038162786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787#discussion_r2038390947
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -20,60 +22,41 @@
> [...]
>  
>    # packages/python/plotly/optional-requirements.txt
>    optional-dependencies = {
> -    orca = [
> -      orca
> -      requests
> -      psutil
> -    ];

Orca seems to have been deprecated (and as you've noted, the dependency has been removed), so this seems reasonable.
