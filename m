From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Tue, 18 Mar 2025 07:43:58 +0000
Message-ID: <389441.rc2000392773@nixpkgs.nixlore.dev>
In-Reply-To: <389441.rc1997656086@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev> <389441.rc1997656086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441#discussion_r2000392773
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libpulseaudio
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    pulsectl
> +    pygobject3
> +  ];
> +

Probably I am doing something wrong on my side here. Again, If you could link something to read that elaborates the process that would help.  

Btw is this PR ready to merge?
