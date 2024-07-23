From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] showtime: init at 46.3
Date: Tue, 23 Jul 2024 13:07:39 +0000
Message-ID: <318197.rc1688033983@nixpkgs.nixlore.dev>
In-Reply-To: <318197.patch.fd56a80fbeef@nixpkgs.nixlore.dev>
References: <318197@nixpkgs.nixlore.dev> <318197.patch.fd56a80fbeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318197#discussion_r1688033983
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/showtime/package.nix b/pkgs/by-name/sh/showtime/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "showtime";
> +  version = "46.3";
> +  pyproject = false;
> +
> +  src = fetchFromGitLab {
> +    owner = "GNOME/Incubator";

```suggestion
    group = "GNOME";
    owner = "Incubator";
```

Not sure which is preferred. Papers uses `owner = "GNOME/Incubator";` while decibels uses `group = "GNOME";`.
