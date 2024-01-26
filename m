From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Fri, 26 Jan 2024 23:08:05 +0000
Message-ID: <283874.rc1468227075@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468073307@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468073307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468227075
X-GitHub-Login: heywoodlh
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

See https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468226947
