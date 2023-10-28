From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sat, 28 Oct 2023 13:19:01 +0000
Message-ID: <263242.rc1375253741@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1375195618@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1375195618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375253741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +, yt-dlp
> +, libadwaita
> +, libsoup_3
> +, glib-networking
> +,
> +}:
> +let
> +  # pydbus from mpris_server is constrained to python310

has to stay at 3.10 due to nuitka.
```
Nuitka:WARNING: Cannot detect Linux distribution, this may prevent optimization.
Nuitka:WARNING: The Python version '3.11' is not currently supported. Expect problems.
FATAL: The Python version '3.11' is not supported by Nuitka '1.4.8', but an upcoming release will add it. In the mean time use '3.10' instead.
```
