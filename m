From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassette-framework: init at 0.2.0
Date: Sun, 09 Feb 2025 23:40:42 +0000
Message-ID: <380406.rc1948270003@nixpkgs.nixlore.dev>
In-Reply-To: <380406.patch.1d702cf8cb37@nixpkgs.nixlore.dev>
References: <380406@nixpkgs.nixlore.dev> <380406.patch.1d702cf8cb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380406#discussion_r1948270003
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cassette-framework/package.nix b/pkgs/by-name/ca/cassette-framework/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    xcbutilwm
> +    xcbutilkeysyms
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    homepage = "https://github.com/fraawlen/cassette";

add changelog and platform?
