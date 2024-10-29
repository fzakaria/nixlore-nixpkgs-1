From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spmp: init at 0.3.2
Date: Tue, 29 Oct 2024 07:45:42 +0000
Message-ID: <324814.rc1820282226@nixpkgs.nixlore.dev>
In-Reply-To: <324814@nixpkgs.nixlore.dev>
References: <324814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324814#discussion_r1820282226
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spmp/package.nix b/pkgs/by-name/sp/spmp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  meta = {
> +    description = "YouTube Music client with a focus on customisation of colours and song metadata";
> +    homepage = "https://github.com/toasterofbread/spmp";
> +    changelog = "https://github.com/toasterofbread/spmp/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "spmp";
> +    maintainers = with lib.maintainers; [ spl3g ];

```suggestion
    maintainers = with lib.maintainers; [ spl3g ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
