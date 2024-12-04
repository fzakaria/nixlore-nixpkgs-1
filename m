From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knock: init at 0.8
Date: Wed, 04 Dec 2024 07:30:31 +0000
Message-ID: <356740.rc1868849097@nixpkgs.nixlore.dev>
In-Reply-To: <356740.patch.bed6f9f48317@nixpkgs.nixlore.dev>
References: <356740@nixpkgs.nixlore.dev> <356740.patch.bed6f9f48317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356740#discussion_r1868849097
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knock/package.nix b/pkgs/by-name/kn/knock/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = {
> +    description = "A port-knocking implementation";
> +    homepage = "https://github.com/jvinet/knock";
> +    changelog = "https://github.com/jvinet/knock/releases";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ theobori ];
> +    mainProgram = "knock";
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.linux;
```
