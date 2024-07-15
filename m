From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: use buildPythonApplication, default to withLdap = false
Date: Mon, 15 Jul 2024 11:20:18 +0000
Message-ID: <326398.rc1677669409@nixpkgs.nixlore.dev>
In-Reply-To: <326398.rc1677618690@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev> <326398.rc1677618690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398#discussion_r1677669409
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -1,6 +1,6 @@
>  { lib
>  , fetchFromGitHub
> -, withLdap ? true
> +, withLdap ? false

Ah right, Thank you! I just removed the python package, wrote 2 sentences of release notes, squashed and rebased.
