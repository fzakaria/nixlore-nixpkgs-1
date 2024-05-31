From: "Johny-LPM" <Johny-LPM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] supergfxctl-plasmoid: init at 2.0.0
Date: Fri, 31 May 2024 08:53:30 +0000
Message-ID: <315196.rc1621999964@nixpkgs.nixlore.dev>
In-Reply-To: <315196.rc1621492184@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev> <315196.rc1621492184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196#discussion_r1621999964
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  buildInputs = [
> +    kdePackages.wrapQtAppsHook

I'm having some trouble with the whole commit squashing
if it's not too much trouble, if and when at all possible, could you help me out?
