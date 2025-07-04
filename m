From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 4.5.2 -> 4.5.2-unstable-2025-07-03
Date: Fri, 04 Jul 2025 08:30:31 +0000
Message-ID: <422159.rc2184730582@nixpkgs.nixlore.dev>
In-Reply-To: <422159.patch.8b31d5da6d7f@nixpkgs.nixlore.dev>
References: <422159@nixpkgs.nixlore.dev> <422159.patch.8b31d5da6d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422159#discussion_r2184730582
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -36,25 +36,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "musescore";
>      repo = "MuseScore";
> -    rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-9jafh9zyf+tuC+WU6nQIMBVm+Gqqcig8jS2R1h/YnIo=";
> +    rev = "0ff2476af4e16286ee9f7cf2322715273a0117e0";
> +    sha256 = "sha256-0ixQfAyAyRmuIrlPosCV/VucKJYYvxjL2o4pkVb5Sd8=";

```suggestion
    hash = "sha256-0ixQfAyAyRmuIrlPosCV/VucKJYYvxjL2o4pkVb5Sd8=";
```
