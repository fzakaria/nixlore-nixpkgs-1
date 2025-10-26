From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Sun, 26 Oct 2025 19:30:12 +0000
Message-ID: <396451.rc2464026751@nixpkgs.nixlore.dev>
In-Reply-To: <396451.patch.1a9867167dd7@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.patch.1a9867167dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2464026751
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -136,6 +136,8 @@ let
>              [ "--config=${config}" ];
>            includes = [ "*.md" ];
>          };
> +
> +        programs.zizmor.enable = true;

Fantastic how small the actual diff to enable this becomes! :)
