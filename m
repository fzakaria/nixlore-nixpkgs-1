From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: use buildPythonApplication, default to withLdap = false
Date: Mon, 15 Jul 2024 10:30:48 +0000
Message-ID: <326398.rc1677618690@nixpkgs.nixlore.dev>
In-Reply-To: <326398.patch.c437fb23e125@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev> <326398.patch.c437fb23e125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398#discussion_r1677618690
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -1,6 +1,6 @@
>  { lib
>  , fetchFromGitHub
> -, withLdap ? true
> +, withLdap ? false

I guess this was just accidentally pushed? Or do you propose changing the default here?
