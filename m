From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init non-bootstrap stage0-posix tools
Date: Sun, 22 Oct 2023 23:51:37 +0000
Message-ID: <262744.rc1367993623@nixpkgs.nixlore.dev>
In-Reply-To: <262744.patch.f1a2feaa969f@nixpkgs.nixlore.dev>
References: <262744@nixpkgs.nixlore.dev> <262744.patch.f1a2feaa969f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262744#discussion_r1367993623
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mescc-tools/package.nix b/pkgs/by-name/me/mescc-tools/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mescc-tools";
> +  version = "unstable-2023-05-23";
> +
> +  src = fetchgit {
> +    url = "https://git.savannah.gnu.org/git/mescc-tools.git";
> +    rev = "632357f807b7a5e518d1df368d465aebc7b4d139";
> +    hash = "sha256-jFDrmzsjKEQKOKlsch1ceWtzUhoJAJVyHjXGVhjE9/U=";

```suggestion
    hash = "sha256-vDgafhwxy5dNyiPVawlzbrrDIWsbXvd6x2CqN/ME+fc=";
```
