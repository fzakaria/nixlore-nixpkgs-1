From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sun, 24 Nov 2024 14:37:33 +0000
Message-ID: <333545.rc1855465004@nixpkgs.nixlore.dev>
In-Reply-To: <333545.rc1855171483@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.rc1855171483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1855465004
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  ];
> +
> +  unpackPhase = ''
> +    # Merge the app and the models from github
> +    tar -xzpf "${builtins.elemAt srcs 0}" recognize;
> +    tar -xzpf "${builtins.elemAt srcs 1}" recognize-${version}/models;
> +    mv recognize-${version}/models recognize

yes, done
