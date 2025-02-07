From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Fri, 07 Feb 2025 04:01:56 +0000
Message-ID: <369574.rc1945922843@nixpkgs.nixlore.dev>
In-Reply-To: <369574.patch.5af4b5e675d7@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.patch.5af4b5e675d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1945922843
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  libXext,
> +  libglvnd,
> +  gitUpdater,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gpu-screen-recorder-notification";
> +  version = "1.0.2";

```suggestion
  version = "1.0.3";
```
