From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-pass: init at 23.1.2
Date: Sat, 25 Nov 2023 16:12:24 +0000
Message-ID: <269769.rc1405158799@nixpkgs.nixlore.dev>
In-Reply-To: <269769.patch.76c0d6b39b40@nixpkgs.nixlore.dev>
References: <269769@nixpkgs.nixlore.dev> <269769.patch.76c0d6b39b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269769#discussion_r1405158799
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/wofi-pass.nix b/pkgs/tools/security/pass/wofi-pass.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A script to make wofi work with password-store";
> +    homepage = "https://github.com/schmidtandreas/wofi-pass";
> +    maintainers = with lib.maintainers; [ akechishiro ];
> +    license = lib.licenses.gpl2Plus;
> +    platforms = with lib.platforms; linux;

```suggestion
    platforms = with lib.platforms; [ linux ];
```
