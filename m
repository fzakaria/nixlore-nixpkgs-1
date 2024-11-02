From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootc: init at 1.1.0
Date: Sat, 02 Nov 2024 08:20:44 +0000
Message-ID: <352931.rc1826524819@nixpkgs.nixlore.dev>
In-Reply-To: <352931.patch.3f9c147fde16@nixpkgs.nixlore.dev>
References: <352931@nixpkgs.nixlore.dev> <352931.patch.3f9c147fde16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352931#discussion_r1826524819
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootc/package.nix b/pkgs/by-name/bo/bootc/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Boot and upgrade via container images";
> +    homepage = "https://containers.github.io/bootc";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ thesola10 ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "Boot and upgrade via container images";
    homepage = "https://containers.github.io/bootc";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ thesola10 ];
    platforms = lib.platforms.linux;
```
