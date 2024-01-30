From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Tue, 30 Jan 2024 16:52:45 +0000
Message-ID: <268559.rc1471605408@nixpkgs.nixlore.dev>
In-Reply-To: <268559.patch.25041c54e20a@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.patch.25041c54e20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1471605408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-rs/default.nix b/pkgs/os-specific/linux/tuxedo-rs/default.nix
> @@ -1,36 +1,36 @@
> [...]
>    postInstall = ''
>      install -Dm444 tailord/com.tux.Tailor.conf -t $out/share/dbus-1/system.d
>    '';
>  
>    meta = with lib; {
> -    description = "Rust utilities for interacting with hardware from TUXEDO Computers";
> +    description =
> +      "Rust utilities for interacting with hardware from TUXEDO Computers";

I don't think this is an improvement to the code and a bad formatting decission by nixfmt.
