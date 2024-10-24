From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pyballista, a python module for Apache Ballista
Date: Thu, 24 Oct 2024 06:44:15 +0000
Message-ID: <304762.rc1814363525@nixpkgs.nixlore.dev>
In-Reply-To: <304762.patch.039d9016bebe@nixpkgs.nixlore.dev>
References: <304762@nixpkgs.nixlore.dev> <304762.patch.039d9016bebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304762#discussion_r1814363525
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyballista/default.nix b/pkgs/development/python-modules/pyballista/default.nix
> @@ -0,0 +1,68 @@
> +with import <nixpkgs> {};

```suggestion
```
You need to mention the module in `pkgs/top-level/python-packages.nix`
