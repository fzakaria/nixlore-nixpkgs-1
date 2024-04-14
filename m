From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiddify-next: init at 1.1.1
Date: Sun, 14 Apr 2024 06:33:14 +0000
Message-ID: <303085.rc1564503801@nixpkgs.nixlore.dev>
In-Reply-To: <303085.patch.32b565fabbf5@nixpkgs.nixlore.dev>
References: <303085@nixpkgs.nixlore.dev> <303085.patch.32b565fabbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303085#discussion_r1564503801
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-next/package.nix b/pkgs/by-name/hi/hiddify-next/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    longDescription = ''
> +      Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc.
> +    '';
> +    homepage = "https://github.com/hiddify/hiddify-next";
> +    license = licenses.cc-by-nc-sa-40;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ wenjinnn ];
> +    mainProgram = "hiddify";

```suggestion
    mainProgram = "hiddify";
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
