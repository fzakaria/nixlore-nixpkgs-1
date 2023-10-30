From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifywm: ensure all files are propagated
Date: Mon, 30 Oct 2023 09:50:25 +0000
Message-ID: <261501.rc1375939083@nixpkgs.nixlore.dev>
In-Reply-To: <261501.patch.d97875bc5f50@nixpkgs.nixlore.dev>
References: <261501@nixpkgs.nixlore.dev> <261501.patch.d97875bc5f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261501#discussion_r1375939083
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifywm/default.nix b/pkgs/applications/audio/spotifywm/default.nix
> @@ -1,39 +1,63 @@
> [...]
> +  makeBinaryWrapper,
> +  spotify,
> +  symlinkJoin,
> +}:
> +let
> +  spotifywm = stdenv.mkDerivation {
> +    pname = "spotifywm-unstable";
> +    version = "2022-10-25";

```suggestion
    pname = "spotifywm";
    version = "unstable-2022-10-25";
```
