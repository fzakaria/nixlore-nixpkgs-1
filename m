From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vibrantLinux: init at 2.1.10
Date: Thu, 07 Dec 2023 00:55:07 +0000
Message-ID: <272579.rc1418170729@nixpkgs.nixlore.dev>
In-Reply-To: <272579.patch.2d5fcca24d1b@nixpkgs.nixlore.dev>
References: <272579@nixpkgs.nixlore.dev> <272579.patch.2d5fcca24d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272579#discussion_r1418170729
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vibrantlinux/package.nix b/pkgs/by-name/vi/vibrantlinux/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "vibrantLinux";
> +  version = "2.1.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "libvibrant";
> +    repo = pname;

```suggestion
    repo = "vibrantLinux";
```
