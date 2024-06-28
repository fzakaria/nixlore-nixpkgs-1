From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Fri, 28 Jun 2024 17:55:50 +0000
Message-ID: <319628.rc1659124746@nixpkgs.nixlore.dev>
In-Reply-To: <319628.rc1658293335@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev> <319628.rc1658293335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#discussion_r1659124746
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/create-dmg/package.nix b/pkgs/by-name/cr/create-dmg/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  dontBuild = true;
> +
> +  installFlags = [ "prefix=$(out)" ];
> +
> +  meta = {
> +    description = "A shell script to build fancy DMGs";

Added on most recent commit, thanks!
