From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autologin: init at 1.0.0
Date: Sat, 21 Sep 2024 13:12:20 +0000
Message-ID: <340557.rc1769554511@nixpkgs.nixlore.dev>
In-Reply-To: <340557.patch.d8eefe565547@nixpkgs.nixlore.dev>
References: <340557@nixpkgs.nixlore.dev> <340557.patch.d8eefe565547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340557#discussion_r1769554511
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autologin/package.nix b/pkgs/by-name/au/autologin/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "autologin";
> +  version = "1.0.0";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~kennylevinsen";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-Cy4v/1NuaiSr5Bl6SQMWk5rga8h1QMBUkHpN6M3bWOc=";

```suggestion
    hash = "sha256-Cy4v/1NuaiSr5Bl6SQMWk5rga8h1QMBUkHpN6M3bWOc=";
```
