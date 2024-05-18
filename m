From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: init at 0.7.1
Date: Sat, 18 May 2024 11:18:49 +0000
Message-ID: <311593.rc1605763425@nixpkgs.nixlore.dev>
In-Reply-To: <311593.patch.066472d28aec@nixpkgs.nixlore.dev>
References: <311593@nixpkgs.nixlore.dev> <311593.patch.066472d28aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311593#discussion_r1605763425
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  meta = with lib; {
> +    description = "A Quickshare client in Rust";
> +    homepage = "https://github.com/Martichou/rquickshare";
> +    changelog = "https://github.com/Martichou/rquickshare/blob/master/CHANGELOG.md#071-2024-05-01"; # edit anker with each release
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ hannesgith ];
> +    mainProgram = "rquickshare";
> +    platforms = platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
