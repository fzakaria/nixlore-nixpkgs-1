From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper-bridge-manager: init 0.12.0
Date: Tue, 23 Jul 2024 16:42:35 +0000
Message-ID: <329443.rc1688384237@nixpkgs.nixlore.dev>
In-Reply-To: <329443.rc1688352718@nixpkgs.nixlore.dev>
References: <329443@nixpkgs.nixlore.dev> <329443.rc1688352718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329443#discussion_r1688384237
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper-bridge-manager/package.nix b/pkgs/by-name/be/beeper-bridge-manager/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoModule rec {
> +  pname = "bbctl";
> +  version = "0.12.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "beeper";
> +    repo = "bridge-manager";
> +    rev = "v${version}";

Thanks for your quick response! Feel free to resolve this and the other threads (for some reason GitHub does not render `Resolve Thread` button for me).
