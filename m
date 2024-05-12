From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Sun, 12 May 2024 13:26:59 +0000
Message-ID: <306216.rc1597637664@nixpkgs.nixlore.dev>
In-Reply-To: <306216.patch.cf77d47c8327@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev> <306216.patch.cf77d47c8327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#discussion_r1597637664
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcontrolcenter/package.nix b/pkgs/by-name/mc/mcontrolcenter/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/dmitry-s93/MControlCenter";
> +    description = "Tool to change the settings of MSI laptops running Linux";
> +    license = licenses.gpl3Plus;
> +    platforms = with platforms; linux;

```suggestion
    platforms = platforms.linux;
```
