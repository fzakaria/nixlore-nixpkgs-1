From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Mon, 04 Nov 2024 07:45:57 +0000
Message-ID: <332658.rc1827304761@nixpkgs.nixlore.dev>
In-Reply-To: <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev> <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#discussion_r1827304761
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeshow/package.nix b/pkgs/by-name/fr/freeshow/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      "x86_64-darwin"
> +      "x86_64-linux"
> +    ];
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +  };
> +
> +in
> +if stdenv.isDarwin then

```suggestion
if stdenv.hostPlatform.isDarwin then
```
