From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Mon, 20 May 2024 22:03:10 +0000
Message-ID: <309096.rc1607337984@nixpkgs.nixlore.dev>
In-Reply-To: <309096.patch.45641b910784@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev> <309096.patch.45641b910784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#discussion_r1607337984
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt310/package.nix b/pkgs/by-name/cu/cups-brother-dcpt310/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Brother DCP-T310 printer driver";
> +    license = with licenses; [ unfree gpl2Plus ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode fromSource ];
> +    maintainers = with maintainers; [ inexcode ];
> +    platforms = [ "x86_64-linux" "i686-linux" ];
> +    homepage = "http://www.brother.com/";

```suggestion
    homepage = "https://www.brother.com/";
```
