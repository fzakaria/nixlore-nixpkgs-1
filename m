From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-q-cli: init at 1.7.2
Date: Mon, 17 Mar 2025 22:23:04 +0000
Message-ID: <390746.rc1999757077@nixpkgs.nixlore.dev>
In-Reply-To: <390746@nixpkgs.nixlore.dev>
References: <390746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390746#discussion_r1999757077
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q_/q_cli/package.nix b/pkgs/by-name/q_/q_cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    glib
> +    gtk3
> +    webkitgtk_4_1
> +    libsoup_3
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/q_cli $out/bin/q

The executable name on other platforms is just `q` so aiming for consistency. Is there a downside to this?
