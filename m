From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3-swap-focus: init at 0.4.5
Date: Mon, 10 Mar 2025 16:20:55 +0000
Message-ID: <388654.rc1987627959@nixpkgs.nixlore.dev>
In-Reply-To: <388654.patch.2fa97f57e40e@nixpkgs.nixlore.dev>
References: <388654@nixpkgs.nixlore.dev> <388654.patch.2fa97f57e40e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388654#discussion_r1987627959
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3-swap-focus/package.nix b/pkgs/by-name/i3/i3-swap-focus/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  build-system = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.wheel
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    i3ipc

can probably remove with; if there is only one dependency
