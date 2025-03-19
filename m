From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Wed, 19 Mar 2025 03:36:51 +0000
Message-ID: <389441.rc2002352693@nixpkgs.nixlore.dev>
In-Reply-To: <389441.rc2000403870@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev> <389441.rc2000403870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441#discussion_r2002352693
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pygobject3
> +  ];
> +
> +  optional-dependencies = [
> +    ladspaPlugins
> +    # pulse-vumeter
> +    # noise-suppression-for-voice
> +  ];

only when using this `python3.pkgs.buildPythonApplication` right?
