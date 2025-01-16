From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-hass-agent: init at 11.1.2
Date: Thu, 16 Jan 2025 04:05:49 +0000
Message-ID: <374215.rc1917633883@nixpkgs.nixlore.dev>
In-Reply-To: <374215.patch.3fae2f4a2797@nixpkgs.nixlore.dev>
References: <374215@nixpkgs.nixlore.dev> <374215.patch.3fae2f4a2797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374215#discussion_r1917633883
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-hass-agent/package.nix b/pkgs/by-name/go/go-hass-agent/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  mage,
> +
> +  libglvnd,
> +  xorg,
> +}:
> +let
> +  mageArgs = "-d build/magefiles -w .";
> +in

not necessary imo
