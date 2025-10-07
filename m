From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Tue, 07 Oct 2025 02:30:47 +0000
Message-ID: <332296.rc2409164752@nixpkgs.nixlore.dev>
In-Reply-To: <332296.rc2403575516@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.rc2403575516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2409164752
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    libnetfilter_queue
> +    libnfnetlink
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    echo "PWD: "$(pwd)
> +    echo "SRC: ${src}"

Fixed, pushed fixup commits that can be rebased when ready
