From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init at 0.8.7
Date: Tue, 01 Oct 2024 19:12:56 +0000
Message-ID: <345714.rc1783363435@nixpkgs.nixlore.dev>
In-Reply-To: <345714.rc1783359454@nixpkgs.nixlore.dev>
References: <345714@nixpkgs.nixlore.dev> <345714.rc1783359454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345714#discussion_r1783363435
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +    license = lib.licenses.asl20;
> +    platforms = [
> +      "aarch64-linux"
> +      "aarch64-darwin"
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +    ];
> +    maintainers = with lib.maintainers; [ aucub ];

Yup, this should work.

```nix
sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
