From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spike: 1.1.0 -> 1.1.0-unstable-2024-09-21
Date: Wed, 25 Sep 2024 08:17:19 +0000
Message-ID: <344380.rc1774780307@nixpkgs.nixlore.dev>
In-Reply-To: <344380.patch.700164b47989@nixpkgs.nixlore.dev>
References: <344380@nixpkgs.nixlore.dev> <344380.patch.700164b47989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344380#discussion_r1774780307
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spike/default.nix b/pkgs/applications/virtualization/spike/default.nix
> @@ -1,30 +1,21 @@
> [...]
> -    })
> -  ];
> -
>    nativeBuildInputs = [ dtc ];
>    enableParallelBuilding = true;
>  
> -  postPatch = ''
> +  patchPhase = ''

```suggestion
  postPatch = ''
```

... why change this?
