From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: 0.12.4 -> 13.0.2
Date: Thu, 31 Jul 2025 12:19:35 +0000
Message-ID: <417221.rc2245225279@nixpkgs.nixlore.dev>
In-Reply-To: <417221.patch.724823fe237d@nixpkgs.nixlore.dev>
References: <417221@nixpkgs.nixlore.dev> <417221.patch.724823fe237d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417221#discussion_r2245225279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -47,17 +47,17 @@ stdenv.mkDerivation rec {
> [...]
>    # attribute as some modules might not be compatible with a newer prosody
>    # version.
>    communityModules = fetchhg {
>      url = "https://hg.prosody.im/prosody-modules";
> -    rev = "d3a72777f149";
> -    hash = "sha256-qLuhEdvtOMfu78oxLUZKWZDb/AME1+IRnk0jkQNxTU8=";
> +    rev = "a4d7fefa4a8b";
> +    sha256 = "sha256-lPxKZlIVyAt1Nx+PQ0ru0qihJ1ecBbvO0fMk+5D+NzE=";

```suggestion
    hash = "sha256-lPxKZlIVyAt1Nx+PQ0ru0qihJ1ecBbvO0fMk+5D+NzE=";
```
