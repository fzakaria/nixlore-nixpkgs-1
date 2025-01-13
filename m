From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Mon, 13 Jan 2025 01:24:42 +0000
Message-ID: <373316.rc1912589377@nixpkgs.nixlore.dev>
In-Reply-To: <373316.patch.ae625955d527@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev> <373316.patch.ae625955d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#discussion_r1912589377
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astroterm/package.nix b/pkgs/by-name/as/astroterm/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Celestial viewer for the terminal, written in C";
> +    homepage = "https://github.com/da-luce/astroterm/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ da-luce ];
> +    mainProgram = "astroterm";
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = lib.platforms.unix;
```
