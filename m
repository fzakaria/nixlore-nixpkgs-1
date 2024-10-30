From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DocBook schemas: refactor to the unified `docbook` package, add 5.1 and 5.2
Date: Wed, 30 Oct 2024 00:23:06 +0000
Message-ID: <351706.rc1821688754@nixpkgs.nixlore.dev>
In-Reply-To: <351706.r2403307292@nixpkgs.nixlore.dev>
References: <351706@nixpkgs.nixlore.dev> <351706.r2403307292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351706#discussion_r1821688754
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docbook/generic-sgml-dtd.nix b/pkgs/by-name/do/docbook/generic-sgml-dtd.nix
> @@ -0,0 +1,75 @@
> +{

`generic` is a bad name. `make-sgml-dtd` or `build-sgml-dtd` is way better.
