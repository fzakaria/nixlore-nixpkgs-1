From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gose: init at 0.8.0
Date: Fri, 08 Nov 2024 09:13:49 +0000
Message-ID: <354159.rc1833984179@nixpkgs.nixlore.dev>
In-Reply-To: <354159.patch.6347c8ba51d0@nixpkgs.nixlore.dev>
References: <354159@nixpkgs.nixlore.dev> <354159.patch.6347c8ba51d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354159#discussion_r1833984179
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  passthru = {
> +    updateScript = gitUpdater {
> +      rev-prefix = "v";
> +    };
> +  };
> +
> +  meta = {
> +    description = "GoSƐ: A terascale file-uploader";

```suggestion
    description = "Modern and scalable file-uploader focusing on scalability and simplicity";
```
