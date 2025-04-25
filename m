From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add zconway
Date: Fri, 25 Apr 2025 22:25:31 +0000
Message-ID: <380371.rc2060961497@nixpkgs.nixlore.dev>
In-Reply-To: <380371.patch.24e60e05f55a@nixpkgs.nixlore.dev>
References: <380371@nixpkgs.nixlore.dev> <380371.patch.24e60e05f55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380371#discussion_r2060961497
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zc/zconway/package.nix b/pkgs/by-name/zc/zconway/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  zigBuildFlags = [ "--release=fast" ];
> +
> +  dontUseZigCheck = true;
> +
> +  meta = with lib; {
> +    description = "zConway is a Terminal Conway's game of life simulator written in zig";

```suggestion
    description = "Terminal Conway's game of life simulator written in zig";
```
