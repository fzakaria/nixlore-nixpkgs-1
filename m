From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Reword the system switch chapter
Date: Fri, 20 Oct 2023 13:46:21 +0000
Message-ID: <262300.rc1366999625@nixpkgs.nixlore.dev>
In-Reply-To: <262300.patch.20d2eee89c78@nixpkgs.nixlore.dev>
References: <262300@nixpkgs.nixlore.dev> <262300.patch.20d2eee89c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262300#discussion_r1366999625
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/unit-handling.section.md b/nixos/doc/manual/development/unit-handling.section.md
> @@ -1,65 +1,65 @@
> [...]
> +  - `.mount` units will be **reload**ed if only their `Options` changed. If anything
> +    else changed (like `What`), they will be **restart**ed unless they are the mount
> +    unit for `/` or `/nix` in which case they will be reloaded to prevent the system
>      from crashing. Note that this is the case for `.mount` units and not for
>      mounts from `/etc/fstab`. These are explained in [](#sec-switching-systems).
> 
> -  - `.socket` units are currently ignored. This is to be fixed at a later
> +  - `.socket` units will currently be ignored. This wilwill fixed at a later

wilwill -> will be?
