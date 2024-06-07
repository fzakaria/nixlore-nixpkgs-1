From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 17:04:06 +0000
Message-ID: <317959.rc1631481664@nixpkgs.nixlore.dev>
In-Reply-To: <317959.rc1631452571@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev> <317959.rc1631452571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#discussion_r1631481664
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ncpamixer/default.nix b/pkgs/applications/audio/ncpamixer/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    description = "An ncurses mixer for PulseAudio inspired by pavucontrol";
> +    description = "Ncurses mixer for PulseAudio inspired by pavucontrol";

Similar to the previous comment above. Question is what is more is helpful if the description lists technologies, e.g. ncurses.
```suggestion
    description = "Console mixer for PulseAudio inspired by pavucontrol";
```
