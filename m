From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sat, 04 Oct 2025 10:01:10 +0000
Message-ID: <369574.rc2403887371@nixpkgs.nixlore.dev>
In-Reply-To: <369574.patch.5af4b5e675d7@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.patch.5af4b5e675d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2403887371
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gpu-screen-recorder-notification";
> +  version = "1.0.8";
> +
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";

Nitpick, but doing this makes it needlessly hard to copy out the URL, for (in my opinion) diminishing returns.
