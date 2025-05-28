From: "VoidNoi" <VoidNoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serenityos-emoji-font: init at 0-unstable-2025-05-31
Date: Wed, 28 May 2025 17:13:28 +0000
Message-ID: <407778.rc2112386275@nixpkgs.nixlore.dev>
In-Reply-To: <407778.rc2101227766@nixpkgs.nixlore.dev>
References: <407778@nixpkgs.nixlore.dev> <407778.rc2101227766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407778#discussion_r2112386275
X-GitHub-Login: VoidNoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serenityos-emoji-font/package.nix b/pkgs/by-name/se/serenityos-emoji-font/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  fetchurl,
> +}:
> +stdenv.mkDerivation {
> +  pname = "serenityos-emoji-font";
> +  version = "1.0";
> +  src = fetchurl {
> +    url = "https://linusg.github.io/serenityos-emoji-font/SerenityOS-Emoji.ttf";
> +    hash = "sha256-V4lBNZNyr9hS/kMIWkSuLv+Av7xH9jXBjRofVOYeQ6I=";

I didn't receive an answer so I implemented the build steps
