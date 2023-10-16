From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwaylandvideobridge: init at 0.2
Date: Mon, 16 Oct 2023 03:34:18 +0000
Message-ID: <261302.rc1360066504@nixpkgs.nixlore.dev>
In-Reply-To: <261302.rc1360005723@nixpkgs.nixlore.dev>
References: <261302@nixpkgs.nixlore.dev> <261302.rc1360005723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261302#discussion_r1360066504
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/xwaylandvideobridge/default.nix b/pkgs/tools/wayland/xwaylandvideobridge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    libsForQt5.kpipewire
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  preFixup = ''
> +    wrapQtApp "$out/bin/xwaylandvideobridge"
> +  '';

Thanks. Also, the initial version was built and tested locally before sending this PR, the conversation here is just a part of the review process.
