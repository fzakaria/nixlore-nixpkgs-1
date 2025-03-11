From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3-swap-focus: init at 0.4.5
Date: Tue, 11 Mar 2025 14:18:52 +0000
Message-ID: <388654.rc1989394488@nixpkgs.nixlore.dev>
In-Reply-To: <388654.rc1987627959@nixpkgs.nixlore.dev>
References: <388654@nixpkgs.nixlore.dev> <388654.rc1987627959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388654#discussion_r1989394488
X-GitHub-Login: sandptel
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

sure 👍
