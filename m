From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update octoprint plugins
Date: Mon, 05 Aug 2024 17:05:20 +0000
Message-ID: <319931.rc1704409509@nixpkgs.nixlore.dev>
In-Reply-To: <319931.patch.2483b8af3dc5@nixpkgs.nixlore.dev>
References: <319931@nixpkgs.nixlore.dev> <319931.patch.2483b8af3dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319931#discussion_r1704409509
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -289,6 +435,27 @@ in
> [...]
> +      rev = version;
> +      sha256 = "sha256-w1PBxO+Qf7cSSNocu7BiulZE7kesSa+LGV3uJlmd0ao=";
> +    };
> +
> +    propagatedBuildInputs = with super; [ psutil  ];
> +
> +    meta = with lib; {
> +      description = "A plugin to view the current CPU and RAM usage on your system";

```suggestion
      description = "Plugin to view the current CPU and RAM usage on your system";
```
