From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Mon, 09 Jun 2025 21:48:49 +0000
Message-ID: <415035.rc2136561006@nixpkgs.nixlore.dev>
In-Reply-To: <415035.rc2134822419@nixpkgs.nixlore.dev>
References: <415035@nixpkgs.nixlore.dev> <415035.rc2134822419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415035#discussion_r2136561006
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchFromGitHub,
> +  libpulseaudio,
> +  libappindicator,
> +  gobject-introspection,
> +  gtk3,
> +
> +}:
> +python3Packages.buildPythonApplication rec {

My apologies for the confusion, it seems that the `buildPythonApplication` function specifically does not follow this convention and I wasn't aware of that until now. In that case, I think continuing to use `rec` is appropriate.
