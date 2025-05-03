From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poliedros: init at 1.0.1
Date: Sat, 03 May 2025 21:42:42 +0000
Message-ID: <402192.rc2072471484@nixpkgs.nixlore.dev>
In-Reply-To: <402192.patch.04334ae9f7d3@nixpkgs.nixlore.dev>
References: <402192@nixpkgs.nixlore.dev> <402192.patch.04334ae9f7d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402192#discussion_r2072471484
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poliedros/package.nix b/pkgs/by-name/po/poliedros/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  appstream-glib,
> +  gobject-introspection,
> +  libadwaita,
> +}:
> +let
> +  version = "1.0.1";
> +in
> +python3Packages.buildPythonApplication {

```suggestion
buildPythonApplication {
```
