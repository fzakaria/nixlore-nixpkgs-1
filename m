From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmetronome: init at 0.3.3
Date: Sat, 09 Mar 2024 21:08:14 +0000
Message-ID: <294558.rc1518663641@nixpkgs.nixlore.dev>
In-Reply-To: <294558.patch.bd02f6e2a670@nixpkgs.nixlore.dev>
References: <294558@nixpkgs.nixlore.dev> <294558.patch.bd02f6e2a670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294558#discussion_r1518663641
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmetronome/package.nix b/pkgs/by-name/gm/gmetronome/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A free software metronome and tempo measurement tool";
> +    homepage = "https://gitlab.gnome.org/dqpb/gmetronome";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ aleksana ];
> +    mainProgram = "gmetronome";

```suggestion
    mainProgram = "gmetronome";
    broken = stdenv.isDarwin;
```
