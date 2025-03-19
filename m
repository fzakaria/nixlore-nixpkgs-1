From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Wed, 19 Mar 2025 07:40:55 +0000
Message-ID: <389441.rc2002647363@nixpkgs.nixlore.dev>
In-Reply-To: <389441.rc2000403870@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev> <389441.rc2000403870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441#discussion_r2002647363
X-GitHub-Login: FliegendeWurst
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

Would be good to squash the three commits. Other than that it is ready, yes.
