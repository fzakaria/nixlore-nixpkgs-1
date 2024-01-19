From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 18:00:10 +0000
Message-ID: <281814.rc1459457264@nixpkgs.nixlore.dev>
In-Reply-To: <281814.patch.81d9d36ea917@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev> <281814.patch.81d9d36ea917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#discussion_r1459457264
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsync/package.nix b/pkgs/by-name/bs/bsync/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  runHook postFixup
> +'';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/dooblem/bsync";
> +    description = "Bidirectional Synchronization using Rsync";
> +    license = licenses.gpl3Plus;

The license upstream seems like the normal GPL 3

```suggestion
    license = licenses.gpl3Only;
```
