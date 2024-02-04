From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-webkitgtk: init at unstable-2023-11-10
Date: Sun, 04 Feb 2024 04:17:47 +0000
Message-ID: <284887.rc1477174520@nixpkgs.nixlore.dev>
In-Reply-To: <284887.patch.c55f3fcf845b@nixpkgs.nixlore.dev>
References: <284887@nixpkgs.nixlore.dev> <284887.patch.c55f3fcf845b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284887#discussion_r1477174520
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix b/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "obs-webkitgtk";
> +  version = "unstable-2023-11-10";
> +
> +  src = fetchFromGitHub {
> +    owner = "fzwoch";
> +    repo = "obs-webkitgtk";
> +    rev = version;

@fpletz should I still use the commit hash for the `fetchFromGitHub` invocation?

```suggestion
    rev = "ddf230852c3c338e69b248bdf453a0630f1298a7";
```
