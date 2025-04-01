From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Tue, 01 Apr 2025 07:51:12 +0000
Message-ID: <394838.rc2022337466@nixpkgs.nixlore.dev>
In-Reply-To: <394838.rc2020810058@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev> <394838.rc2020810058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#discussion_r2022337466
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
> @@ -1,15 +1,15 @@
> [...]
>    gitMinimal,
>    portaudio,
>    playwright-driver,
>  }:
>  
>  let
> -  python3 = python312.override {
> +  python3 = python.override {

See #395107 for a rebased approach
