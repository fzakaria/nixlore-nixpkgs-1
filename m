From: "repomaa" <repomaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Fri, 14 Jun 2024 07:55:21 +0000
Message-ID: <319591.rc1639424661@nixpkgs.nixlore.dev>
In-Reply-To: <319591.rc1638708710@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.rc1638708710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1639424661
X-GitHub-Login: repomaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksoloti/package.nix b/pkgs/by-name/ks/ksoloti/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +    '';
> +
> +    dontBuild = true;
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -r * $out
> +    '';

ah great! i was wondering why the postInstall hook wasn't running. this explains it. :+1:
