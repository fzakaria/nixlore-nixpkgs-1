From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-subs-popout: init at 0.5.2
Date: Thu, 11 Jul 2024 16:31:47 +0000
Message-ID: <326326.rc1674328680@nixpkgs.nixlore.dev>
In-Reply-To: <326326.patch.89f3f084d043@nixpkgs.nixlore.dev>
References: <326326@nixpkgs.nixlore.dev> <326326.patch.89f3f084d043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326326#discussion_r1674328680
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-subs-popout/package.nix b/pkgs/by-name/mp/mpv-subs-popout/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "mpv-subs-popout";
> +  version = "0.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sdaqo";
> +    repo = pname;

Avoid `repo = pname` pattern
```suggestion
    repo = "mpv-subs-popout";
```
