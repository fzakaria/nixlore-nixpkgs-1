From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild-structured-log-viewer: init at 2.2.356
Date: Sun, 13 Oct 2024 21:33:23 +0000
Message-ID: <348353.rc1798590021@nixpkgs.nixlore.dev>
In-Reply-To: <348353.patch.99be9899faf0@nixpkgs.nixlore.dev>
References: <348353@nixpkgs.nixlore.dev> <348353.patch.99be9899faf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348353#discussion_r1798590021
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    homepage = "https://github.com/KirillOsenkov/MSBuildStructuredLog";
> +    changelog = "https://github.com/KirillOsenkov/MSBuildStructuredLog/releases/tag/v${finalAttrs.version}";
> +    sourceProvenance = with sourceTypes; [
> +      fromSource
> +      binaryBytecode
> +      binaryNativeCode
> +    ];
> +    license = licenses.mit;

```suggestion
    license = lib.licenses.mit;
```
