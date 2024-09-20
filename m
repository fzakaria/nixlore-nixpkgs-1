From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-16
Date: Fri, 20 Sep 2024 09:21:57 +0000
Message-ID: <341168.rc1768277565@nixpkgs.nixlore.dev>
In-Reply-To: <341168.patch.21ba7effdca5@nixpkgs.nixlore.dev>
References: <341168@nixpkgs.nixlore.dev> <341168.patch.21ba7effdca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341168#discussion_r1768277565
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  env = {
> +    PREFIX = "$(out)";

```suggestion
    PREFIX = placeholder "out";
```

not necessary in this case ,but for education purpose
