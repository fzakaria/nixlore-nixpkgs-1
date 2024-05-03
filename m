From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] dragmap: init at 1.3.0
Date: Fri, 03 May 2024 22:12:32 +0000
Message-ID: <307720.rc1589762993@nixpkgs.nixlore.dev>
In-Reply-To: <307720.rc1586809618@nixpkgs.nixlore.dev>
References: <307720@nixpkgs.nixlore.dev> <307720.rc1586809618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307720#discussion_r1589762993
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativebuildInputs = [ boost ];
> +  buildInputs = [
> +    gtest
> +    zlib
> +  ];
> +
> +  patches = [ ./cstdint.patch ];

Many thanks for your super helpful and detailed review. Regarding patches, I don't have a full link as upstream does not accept PRs. I've pushed a new version, please tell me if that's okay with you.
