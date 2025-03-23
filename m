From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heynote: init at 2.1.3
Date: Sun, 23 Mar 2025 04:16:51 +0000
Message-ID: <391457.rc2009007175@nixpkgs.nixlore.dev>
In-Reply-To: <391457.patch.18bdc742706c@nixpkgs.nixlore.dev>
References: <391457@nixpkgs.nixlore.dev> <391457.patch.18bdc742706c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391457#discussion_r2009007175
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heynote/package.nix b/pkgs/by-name/he/heynote/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    --delete-original $out/heynote.desktop
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Dedicated scratchpad for developers";
> +    homepage = "https://heynote.com/";

```suggestion
    homepage = "https://heynote.com/";
    changelog = "https://github.com/heyman/heynote/releases/v${version}";
```
