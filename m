From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.ibis-framework: 7.1.0 -> 8.0.0
Date: Sat, 17 Feb 2024 06:59:35 +0000
Message-ID: <288207.rc1493250136@nixpkgs.nixlore.dev>
In-Reply-To: <288207.patch.14980426d44d@nixpkgs.nixlore.dev>
References: <288207@nixpkgs.nixlore.dev> <288207.patch.14980426d44d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288207#discussion_r1493250136
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -17,23 +17,25 @@
>  , geopandas
>  , google-cloud-bigquery
>  , google-cloud-bigquery-storage
> -, graphviz-nox
> +, graphviz

why is this changed?
