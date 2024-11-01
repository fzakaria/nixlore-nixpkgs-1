From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: allow custom java -Xmx value
Date: Fri, 01 Nov 2024 16:52:35 +0000
Message-ID: <352597.rc1826058279@nixpkgs.nixlore.dev>
In-Reply-To: <352597.rc1825071310@nixpkgs.nixlore.dev>
References: <352597@nixpkgs.nixlore.dev> <352597.rc1825071310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352597#discussion_r1826058279
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
> @@ -12,6 +12,7 @@
>    glib,
>    webkitgtk_4_0,
>    glib-networking,
> +  settings ? { Xmx = "1024m"; },

Fine by me. :+1: 
For context: I was going to allow overriding more but didn't in the end.
