From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Thu, 13 Jun 2024 18:39:54 +0000
Message-ID: <319591.rc1638724009@nixpkgs.nixlore.dev>
In-Reply-To: <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1638724009
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksoloti/package.nix b/pkgs/by-name/ks/ksoloti/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +      comment = "Ksoloti patcher";
> +      categories = [ "Audio" ];
> +      startupWMClass = "ksoloti";
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "Ksoloti patcher bundled with runtime";

I'm not sure if my suggested description here is correct, but I don't think the existing description is very descriptive unless you're already in the know.

```suggestion
    description = "A program to create sound patches for Ksoloti Core";
```
