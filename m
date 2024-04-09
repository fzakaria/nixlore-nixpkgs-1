From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gembro: init at unstable-2022-01-25
Date: Tue, 09 Apr 2024 10:16:14 +0000
Message-ID: <301308.rc1557385432@nixpkgs.nixlore.dev>
In-Reply-To: <301308.patch.4dbea6faaa24@nixpkgs.nixlore.dev>
References: <301308@nixpkgs.nixlore.dev> <301308.patch.4dbea6faaa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301308#discussion_r1557385432
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gembro/package.nix b/pkgs/by-name/ge/gembro/package.nix
> @@ -0,0 +1,25 @@
> +{lib, fetchFromSourcehut, buildGoModule}:
> +
> +buildGoModule rec {
> +  pname = "gembro";
> +  version = "unstable-2022-01-25";

```suggestion
  version = "0-unstable-2022-01-25";
```
