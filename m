From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schismtracker: 20240809 -> 20241226
Date: Tue, 28 Jan 2025 09:23:08 +0000
Message-ID: <374726.rc1931802311@nixpkgs.nixlore.dev>
In-Reply-To: <374726.patch.8e7f27259cc4@nixpkgs.nixlore.dev>
References: <374726@nixpkgs.nixlore.dev> <374726.patch.8e7f27259cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374726#discussion_r1931802311
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/schismtracker/default.nix b/pkgs/applications/audio/schismtracker/default.nix
> @@ -56,6 +73,8 @@ stdenv.mkDerivation rec {
>        --replace '-lSDL2main' '-lSDL2'
>    '';
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = with lib; {

```suggestion
  meta = {
```
