From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: init at 0.7.1
Date: Sun, 19 May 2024 00:44:17 +0000
Message-ID: <311433.rc1605918282@nixpkgs.nixlore.dev>
In-Reply-To: <311433.patch.b9c9195337ae@nixpkgs.nixlore.dev>
References: <311433@nixpkgs.nixlore.dev> <311433.patch.b9c9195337ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311433#discussion_r1605918282
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +    meta = with lib; {
> +      description = "Rust implementation of NearbyShare/QuickShare from Android for Linux";
> +      homepage = "https://github.com/Martichou/rquickshare";
> +      changelog = "https://github.com/Martichou/rquickshare/blob/v${version}/CHANGELOG.md";
> +      license = licenses.agpl3Plus;
> +      maintainers = with maintainers; [luftmensch-luftmensch];
> +      platforms = ["x86_64-linux"];

```suggestion
      platforms = ["x86_64-linux"];
      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
