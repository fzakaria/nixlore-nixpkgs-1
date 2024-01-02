From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-replay-source: 1.6.12 -> 1.6.13
Date: Tue, 02 Jan 2024 14:55:56 +0000
Message-ID: <277396.rc1439523844@nixpkgs.nixlore.dev>
In-Reply-To: <277396.patch.f9b7b6f57d65@nixpkgs.nixlore.dev>
References: <277396@nixpkgs.nixlore.dev> <277396.patch.f9b7b6f57d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277396#discussion_r1439523844
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "1.6.13";
>  
>    src = fetchFromGitHub {
>      owner = "exeldro";
>      repo = "obs-replay-source";
>      rev = finalAttrs.version;
> -    sha256 = "sha256-MzugH6r/jY5Kg7GIR8/o1BN36FenBzMnqrPUceJmbPs=";
> +    sha256 = "sha256-i64rpIVnUplA9AKZtR3xeByeawca7B00kGmEcKi7DWQ=";

```suggestion
    hash = "sha256-i64rpIVnUplA9AKZtR3xeByeawca7B00kGmEcKi7DWQ=";
```
