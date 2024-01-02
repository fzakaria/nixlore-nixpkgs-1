From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Tue, 02 Jan 2024 06:52:04 +0000
Message-ID: <278108.rc1439189464@nixpkgs.nixlore.dev>
In-Reply-To: <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1439189464
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  meta = with lib; {
> +    description = "Free design software that keeps your flow with AI tools and built-in graphics";
> +    homepage = "https://icons8.com/lunacy";
> +    changelog = "https://lunacy.docs.icons8.com/release-notes/";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ eliandoran ];
> +    platforms = platforms.linux;
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];

```suggestion
    sourceProvenance = [ sourceTypes.binaryBytecode ];
```
