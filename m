From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetragon: 1.2.0 -> 1.4.0
Date: Sat, 29 Mar 2025 15:26:04 +0000
Message-ID: <386485.rc2019830142@nixpkgs.nixlore.dev>
In-Reply-To: <386485.rc2019407179@nixpkgs.nixlore.dev>
References: <386485@nixpkgs.nixlore.dev> <386485.rc2019407179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386485#discussion_r2019830142
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
> @@ -7,68 +7,78 @@
> [...]
>      repo = "tetragon";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-KOR5MMRnhrlcMPqRjzjSJXvitiZQ8/tlxEnBiQG2x/Q=";
> +    hash = "sha256-HOVQdKUIBLq9/2hTokZKvLZOgRQu5/lAwYy1yQa1bus=";
>    };
>  
> +  nativeBuildInputs = [
> +    writableTmpDirAsHomeHook

Hooo interesting, fair enough, leave it there
