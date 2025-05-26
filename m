From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] learn6502: init at 0.2.0
Date: Mon, 26 May 2025 09:22:44 +0000
Message-ID: <409659.rc2106920591@nixpkgs.nixlore.dev>
In-Reply-To: <409659.patch.1b4bae067e5e@nixpkgs.nixlore.dev>
References: <409659@nixpkgs.nixlore.dev> <409659.patch.1b4bae067e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409659#discussion_r2106920591
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/learn6502/package.nix b/pkgs/by-name/le/learn6502/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  postConfigure = ''
> +    pushd ..
> +  '';
> +
> +  preBuild = ''
> +    popd
> +  '';

What is this doing?
