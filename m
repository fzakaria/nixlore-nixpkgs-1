From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Mon, 31 Mar 2025 10:45:32 +0000
Message-ID: <394838.rc2020812597@nixpkgs.nixlore.dev>
In-Reply-To: <394838.rc2020810058@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev> <394838.rc2020810058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#discussion_r2020812597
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

I'll set python312Packages there, then
