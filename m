From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.unite: 72 -> 77
Date: Mon, 27 Nov 2023 05:58:51 +0000
Message-ID: <270321.rc1405647984@nixpkgs.nixlore.dev>
In-Reply-To: <270321.patch.8f54001d9c1d@nixpkgs.nixlore.dev>
References: <270321@nixpkgs.nixlore.dev> <270321.patch.8f54001d9c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270321#discussion_r1405647984
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/unite/default.nix b/pkgs/desktops/gnome/extensions/unite/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "gnome-shell-extension-unite";
> +  version = "77";
> +
> +  src = fetchFromGitHub {
> +    owner = "hardpixel";
> +    repo = "unite-shell";
> +    rev = "v${version}";
> +    sha256 = "sha256-5PClGWOxqwTVaqBySu5I+qavaV1vcKHUvoYJ3Qgcq2o=";

```suggestion
    hash = "sha256-5PClGWOxqwTVaqBySu5I+qavaV1vcKHUvoYJ3Qgcq2o=";
```
