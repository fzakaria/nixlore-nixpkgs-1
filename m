From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Fri, 25 Apr 2025 21:52:44 +0000
Message-ID: <401584.rc2060935428@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2060902993@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2060902993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2060935428
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    libre-graph-api-cpp-qt-client
> +    kdsingleapplication
> +  ];
> +
> +  wrapGApps = false;
> +  meta = {
> +    description = "Desktop Application for OpenCloud";
> +    homepage = "https://opencloud.eu/en";

thanks I totally missed those :)
