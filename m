From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KGeoTag: init at 1.4.0
Date: Mon, 27 Nov 2023 07:15:15 +0000
Message-ID: <270198.rc1405729877@nixpkgs.nixlore.dev>
In-Reply-To: <270198.patch.485684d5d81b@nixpkgs.nixlore.dev>
References: <270198@nixpkgs.nixlore.dev> <270198.patch.485684d5d81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270198#discussion_r1405729877
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kg/kgeotag/package.nix b/pkgs/by-name/kg/kgeotag/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +libsForQt5.mkDerivation rec {
> +  pname = "kgeotag";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "invent.kde.org";
> +    repo = pname;

```suggestion
    repo = "kgeotag";
```
