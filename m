From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.29.2 -> 2.29.4
Date: Mon, 04 Nov 2024 13:40:07 +0000
Message-ID: <353580.rc1827750341@nixpkgs.nixlore.dev>
In-Reply-To: <353580.patch.88108377c668@nixpkgs.nixlore.dev>
References: <353580@nixpkgs.nixlore.dev> <353580.patch.88108377c668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353580#discussion_r1827750341
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dua/default.nix b/pkgs/tools/misc/dua/default.nix
> @@ -7,21 +7,21 @@
> [...]
>      '';
>    };
>  
> -  cargoHash = "sha256-bqWYXcry+mCUNgYS+7+MWfiV+u+3oZZg1o3Q6Mac+vE=";
> +  cargoHash = "sha256-h4Z0Gb4lf/KXrBxU6gEGcRvuhqjUABsggcv/A+AFclo=";
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
>      darwin.apple_sdk.frameworks.Foundation

Please switch to the new darwin sdk pattern: https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295
