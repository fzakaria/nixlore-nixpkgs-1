From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qucs-s: 24.1.0 -> 24.4.1
Date: Tue, 19 Nov 2024 16:27:11 +0000
Message-ID: <348331.rc1848679251@nixpkgs.nixlore.dev>
In-Reply-To: <348331.patch.833cac9d9019@nixpkgs.nixlore.dev>
References: <348331@nixpkgs.nixlore.dev> <348331.patch.833cac9d9019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348331#discussion_r1848679251
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qucsator-rf/package.nix b/pkgs/by-name/qu/qucsator-rf/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "RF circuit simulation kernel for Qucs-S";
> +    homepage = "https://github.com/ra3xdh/qucsator_rf";
> +    license = licenses.gpl2;
> +    mainProgram = "qucsator_rf";
> +    maintainers = with maintainers; [ thomaslepoix ];
> +    platforms = with platforms; linux;

```suggestion
  meta = {
    description = "RF circuit simulation kernel for Qucs-S";
    homepage = "https://github.com/ra3xdh/qucsator_rf";
    license = lib.licenses.gpl2Plus;
    mainProgram = "qucsator_rf";
    maintainers = with lib.maintainers; [ thomaslepoix ];
    platforms = lib.platforms.linux;
```
