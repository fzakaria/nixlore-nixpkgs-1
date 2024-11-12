From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] megasync: 4.9.1.0 -> 5.6.1.0
Date: Tue, 12 Nov 2024 21:46:23 +0000
Message-ID: <352162.rc1838814471@nixpkgs.nixlore.dev>
In-Reply-To: <352162.patch.b0ad8eafb04b@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev> <352162.patch.b0ad8eafb04b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162#discussion_r1838814471
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -1,75 +1,91 @@
> [...]
>      unzip
>    ];
>    buildInputs = [
>      c-ares
>      cryptopp
>      curl
>      ffmpeg
> +    freeimage

Is freeimage really required? It's marked as insecure.
