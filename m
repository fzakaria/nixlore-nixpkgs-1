From: "stalkerhumanoid" <stalkerhumanoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mediafile: 0.10.1 -> 0.12.0
Date: Thu, 14 Mar 2024 11:32:32 +0000
Message-ID: <291184.rc1524687908@nixpkgs.nixlore.dev>
In-Reply-To: <291184.patch.7fd2e73a0134@nixpkgs.nixlore.dev>
References: <291184@nixpkgs.nixlore.dev> <291184.patch.7fd2e73a0134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291184#discussion_r1524687908
X-GitHub-Login: stalkerhumanoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -17,11 +18,25 @@
> [...]
> +        src = fetchPypi {
> +          pname = "mediafile";
> +          inherit version;
> +          hash = "sha256-kpZCoX7lAjuQhiIc6AzcLFHQYCGokNRDOwvVvTLysp8=";
> +        };
> +      });
> +    };
> +  };

From what I could tell:
1. This is how to best use an older version of a package
2. This is kosher and there is precedent for pinning to an older version in the nixpkgs repo

If I am mistaken in either of these, such as if there's a way to depend on an older version of the nixpkg itself (rather than getting it from pypi), please let me know. I was having some trouble finding clear guidance in any docs on this case.
