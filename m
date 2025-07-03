From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eigenwallet: init at 2.0.3
Date: Thu, 03 Jul 2025 13:59:45 +0000
Message-ID: <422100.rc2182874305@nixpkgs.nixlore.dev>
In-Reply-To: <422100@nixpkgs.nixlore.dev>
References: <422100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422100#discussion_r2182874305
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unstoppableswap-gui/package.nix b/pkgs/by-name/un/unstoppableswap-gui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Protocol and desktop application for swapping Monero and Bitcoin";
> +    homepage = "https://unstoppableswap.net";
> +    maintainers = with maintainers; [ JacoMalan1 ];
> +    license = licenses.gpl3Only;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    platforms = platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```
