From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Tue, 01 Oct 2024 21:18:33 +0000
Message-ID: <339059.rc1783543984@nixpkgs.nixlore.dev>
In-Reply-To: <339059.rc1783520789@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.rc1783520789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1783543984
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    webkitgtk
> +    sqlite
> +    libayatana-appindicator
> +  ];
> +
> +  # Based on https://github.com/ente-io/ente/blob/main/auth/linux/packaging/rpm/make_config.yaml
> +  # and https://github.com/ente-io/ente/blob/main/auth/linux/packaging/ente_auth.appdata.xml
> +  desktopItems = makeDesktopItem {

Addressed in #345778
