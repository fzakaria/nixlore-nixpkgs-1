From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Tail-tray
Date: Fri, 07 Feb 2025 12:50:59 +0000
Message-ID: <380047.rc1946480010@nixpkgs.nixlore.dev>
In-Reply-To: <380047.patch.dfd2eb6184e0@nixpkgs.nixlore.dev>
References: <380047@nixpkgs.nixlore.dev> <380047.patch.dfd2eb6184e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380047#discussion_r1946480010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "tail-tray";
> +  version = "v0.2.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "SneWs";
> +    repo = "tail-tray";
> +    rev = version;

```suggestion
  version = "0.2.9";

  src = fetchFromGitHub {
    owner = "SneWs";
    repo = "tail-tray";
    tag = "v${version}";
```
