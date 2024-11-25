From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnvBubblewrap: set meta.mainProgram
Date: Mon, 25 Nov 2024 15:46:27 +0000
Message-ID: <358550.rc1856847430@nixpkgs.nixlore.dev>
In-Reply-To: <358550.rc1856845601@nixpkgs.nixlore.dev>
References: <358550@nixpkgs.nixlore.dev> <358550.rc1856845601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358550#discussion_r1856847430
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -333,6 +333,10 @@ runCommandLocal name
>              '';
>          inherit args fhsenv;
>        };
> +
> +      meta = {
> +        mainProgram = executableName;
> +      } // meta;

Yes. Is this not right?
