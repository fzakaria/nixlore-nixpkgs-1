From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: 1.1.20 -> 1.1.21
Date: Thu, 22 Feb 2024 17:07:32 +0000
Message-ID: <290462.rc1499586871@nixpkgs.nixlore.dev>
In-Reply-To: <290462.rc1498632365@nixpkgs.nixlore.dev>
References: <290462@nixpkgs.nixlore.dev> <290462.rc1498632365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290462#discussion_r1499586871
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
> @@ -7,11 +7,11 @@
> [...]
> -  version = "1.1.20";
> +  version = "1.1.21";
>  
>    src = fetchzip {
> -    url = "https://registry.npmjs.org/meshcentral/-/meshcentral-1.1.20.tgz";
> -    sha256 = "1iykx1lrsd09z3jbykspjgibsbpcgrw5b60dmpzcc1i4fr0zpnz9";
> +    url = "https://registry.npmjs.org/meshcentral/-/meshcentral-1.1.21.tgz";
> +    sha256 = "0iwapln36dxa17hbl38vb3hmx6ijckf0psmf16mri4iq3x3749r9";

That won't work, there's no `sha256:` prefix. Also, the update script needs an update for that. Will take care of that eventually, but I don't consider it a blocker.
