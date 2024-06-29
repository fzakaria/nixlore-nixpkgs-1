From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tipitaka-pali-reader: init at 2.6.1+72
Date: Sat, 29 Jun 2024 05:08:04 +0000
Message-ID: <309198.rc1659588190@nixpkgs.nixlore.dev>
In-Reply-To: <309198.patch.0b01dbcf2564@nixpkgs.nixlore.dev>
References: <309198@nixpkgs.nixlore.dev> <309198.patch.0b01dbcf2564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309198#discussion_r1659588190
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tipitaka-pali-reader/package.nix b/pkgs/by-name/ti/tipitaka-pali-reader/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  '';
> +
> +  meta = with lib; {
> +    description = "Reader with built-in dictionary for the Theravāda Buddhist Tipitaka";
> +    homepage = "https://americanmonk.org/tipitaka-pali-reader/";
> +    license = licenses.gpl3;
> +    mainProgram = "tipitaka-pali-reader";

```suggestion
    mainProgram = "tipitaka-pali-reader";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
