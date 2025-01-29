From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuicam: init at 0.0.2
Date: Wed, 29 Jan 2025 19:52:40 +0000
Message-ID: <377113.rc1934493734@nixpkgs.nixlore.dev>
In-Reply-To: <377113.patch.ba077e0504b1@nixpkgs.nixlore.dev>
References: <377113@nixpkgs.nixlore.dev> <377113.patch.ba077e0504b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377113#discussion_r1934493734
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuicam/package.nix b/pkgs/by-name/tu/tuicam/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    opencv
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Terminal-based camera with switchable modes";
> +    homepage = "https://github.com/hlsxx/tuicam";

```suggestion
    homepage = "https://github.com/hlsxx/tuicam";
    changelog = "https://github.com/hlsxx/tuicam/releases/tag/v${version}";
```
