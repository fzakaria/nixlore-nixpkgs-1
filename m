From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key: 2.10.0 -> 2.12.2
Date: Thu, 31 Oct 2024 06:33:02 +0000
Message-ID: <350313.rc1823825920@nixpkgs.nixlore.dev>
In-Reply-To: <350313.patch.65082aa6669f@nixpkgs.nixlore.dev>
References: <350313@nixpkgs.nixlore.dev> <350313.patch.65082aa6669f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350313#discussion_r1823825920
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/key/default.nix b/pkgs/applications/science/logic/key/default.nix
> @@ -1,32 +1,35 @@
> [...]
> -    gradle_7
> +    gradle
>      makeWrapper
>      copyDesktopItems
> +    git
>    ];
>  
>    executable-name = "KeY";

Nitpick: This is used nowhere except for `meta.mainProgram`.

```suggestion
```
