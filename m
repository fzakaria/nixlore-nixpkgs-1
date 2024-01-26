From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Fri, 26 Jan 2024 19:37:19 +0000
Message-ID: <283874.rc1468073307@nixpkgs.nixlore.dev>
In-Reply-To: <283874.r1846410872@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.r1846410872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468073307
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -104,6 +115,8 @@ let
>        ];
>        hash = "sha256-TAtBlSkfpqsROq3bV9kwDYIJQAXSVkwxQwj3wIYEI7k=";
>      };
> +    aarch64-darwin = darwinFetch;
> +    x86_64-darwin = darwinFetch;

Not sure if this works with `update-source-version` in the update script, but I'd hope it is.
