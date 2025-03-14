From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.rtslib: 2.2.0 -> 2.2.2
Date: Fri, 14 Mar 2025 22:35:08 +0000
Message-ID: <389871.rc1996376141@nixpkgs.nixlore.dev>
In-Reply-To: <389871.patch.988fef7fbf62@nixpkgs.nixlore.dev>
References: <389871@nixpkgs.nixlore.dev> <389871.patch.988fef7fbf62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389871#discussion_r1996376141
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/targetcli-fb/package.nix b/pkgs/by-name/ta/targetcli-fb/package.nix
> @@ -1,33 +1,39 @@
> [...]
>      wrapGAppsNoGuiHook
>      gobject-introspection
>    ];
>    buildInputs = [ glib ];
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> +  dependencies = with python3Packages; [
>      configshell

This should also be `configshell-fb`? Maybe in a follow up pr.
