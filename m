From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxyman: init at 3.1.0
Date: Mon, 09 Jun 2025 05:54:47 +0000
Message-ID: <415135.rc2135076953@nixpkgs.nixlore.dev>
In-Reply-To: <415135.patch.de26efe653f8@nixpkgs.nixlore.dev>
References: <415135@nixpkgs.nixlore.dev> <415135.patch.de26efe653f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415135#discussion_r2135076953
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyman/package.nix b/pkgs/by-name/pr/proxyman/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = {
> +    description = "Proxyman enables developers to capture, inspect, and manipulate HTTP(s) requests/responses with ease.";
> +    homepage = "https://proxyman.com";
> +    changelog = "https://proxyman.com/changelog-windows";
> +    license = lib.licenses.unfree;
> +    mainProgram = "proxyman";
> +    maintainers = with lib.maintainers; [ nilathedragon ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
