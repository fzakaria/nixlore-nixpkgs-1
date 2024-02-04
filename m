From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monkeysAudio: 10.44 -> 10.48
Date: Sun, 04 Feb 2024 06:32:13 +0000
Message-ID: <286203.rc1477187389@nixpkgs.nixlore.dev>
In-Reply-To: <286203.patch.03fc7368f5bd@nixpkgs.nixlore.dev>
References: <286203@nixpkgs.nixlore.dev> <286203.patch.03fc7368f5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286203#discussion_r1477187389
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/monkeys-audio/default.nix b/pkgs/applications/audio/monkeys-audio/default.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "10.48";
>    pname = "monkeys-audio";
>  
>    src = fetchzip {
>      url = "https://monkeysaudio.com/files/MAC_${
>        builtins.concatStringsSep "" (lib.strings.splitString "." finalAttrs.version)}_SDK.zip";
> -    sha256 = "sha256-1JuzlCp9CI979ZT3a3zYfJIowrtQ42p1f9PPG6clQ4s=";
> +    sha256 = "sha256-ZVJ6Czn2PNumMoWQwhJD0tjOJp9a0GxuD8LUMC47aNw=";

```suggestion
    hash = "sha256-ZVJ6Czn2PNumMoWQwhJD0tjOJp9a0GxuD8LUMC47aNw=";
```
