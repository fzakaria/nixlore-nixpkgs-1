From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahk_x11: init at 1.0.4
Date: Sat, 20 Jul 2024 00:24:42 +0000
Message-ID: <298173.rc1685168599@nixpkgs.nixlore.dev>
In-Reply-To: <298173.rc1660042402@nixpkgs.nixlore.dev>
References: <298173@nixpkgs.nixlore.dev> <298173.rc1660042402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298173#discussion_r1685168599
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +in crystal.buildCrystalPackage {
> +
> +  inherit pname version;
> +  src = fetchFromGitHub {
> +    owner = "phil294";
> +    repo = "AHK_X11";
> +    rev = "047a89722f9680b2b753dee59e74a2d05e746849"; # version;

Delete the confusing comment

```suggestion
    rev = "047a89722f9680b2b753dee59e74a2d05e746849";
```
