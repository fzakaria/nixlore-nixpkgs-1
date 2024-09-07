From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscavmgr: init at 0.4.1
Date: Sat, 07 Sep 2024 06:45:12 +0000
Message-ID: <339627.rc1747978151@nixpkgs.nixlore.dev>
In-Reply-To: <339627.rc1747835428@nixpkgs.nixlore.dev>
References: <339627@nixpkgs.nixlore.dev> <339627.rc1747835428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339627#discussion_r1747978151
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscavmgr/package.nix b/pkgs/by-name/os/oscavmgr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = {
> +    description = "Face tracking & utilities for Resonite and VRChat";
> +    homepage = "https://github.com/galister/oscavmgr";
> +    changelog = "https://github.com/galister/oscavmgr/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Scrumplex ];
> +    platforms = lib.platforms.linux;

It can probably build on other platforms, but the applications it's designed to work with only run on Windows and Linux realistically.
