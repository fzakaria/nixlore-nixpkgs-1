From: "croots" <croots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] breseq: init at 0.39.0
Date: Tue, 29 Apr 2025 21:52:54 +0000
Message-ID: <397587.rc2067483530@nixpkgs.nixlore.dev>
In-Reply-To: <397587.rc2065400661@nixpkgs.nixlore.dev>
References: <397587@nixpkgs.nixlore.dev> <397587.rc2065400661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397587#discussion_r2067483530
X-GitHub-Login: croots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    perl
> +    libz
> +    autoconf
> +    automake
> +    libtool
> +  ];
> +
> +  buildPhase = ''

After implementing `autoreconfHook` and `wrapProgram`, I've found this whole section to be unnecessary when building locally so I've just removed it.
