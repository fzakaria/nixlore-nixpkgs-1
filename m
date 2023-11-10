From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifgen: init at 1.2.0
Date: Fri, 10 Nov 2023 05:58:02 +0000
Message-ID: <266595.rc1388943178@nixpkgs.nixlore.dev>
In-Reply-To: <266595.patch.9d68ff32d7d4@nixpkgs.nixlore.dev>
References: <266595@nixpkgs.nixlore.dev> <266595.patch.9d68ff32d7d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266595#discussion_r1388943178
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gifgen/package.nix b/pkgs/by-name/gi/gifgen/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple high quality GIF encoding";
> +    homepage = "https://github.com/lukechilds/gifgen";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ snowflake ];

```suggestion
    maintainers = with maintainers; [ snowflake ];
    mainProgram = "gifgen";
```
