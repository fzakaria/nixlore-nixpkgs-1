From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remotegamepad: init at 0-unstable-2025-03-27
Date: Mon, 03 Feb 2025 16:51:58 +0000
Message-ID: <378852.rc1939719854@nixpkgs.nixlore.dev>
In-Reply-To: <378852.patch.ff4d030ee096@nixpkgs.nixlore.dev>
References: <378852@nixpkgs.nixlore.dev> <378852.patch.ff4d030ee096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378852#discussion_r1939719854
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remotegamepad/package.nix b/pkgs/by-name/re/remotegamepad/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ...
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "remotegamepad";
> +  version = "0-unstable-2025-02-02";
> +  src = fetchurl {
> +    url = "https://download.remotegamepad.com/remotegamepad_amd64.tar.gz";

This is not a stable link as this file will/could change on upstream updates.
Using https://archive.org is a possible solution.
