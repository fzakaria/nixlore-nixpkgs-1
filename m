From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linearmouse: init at 0.9.5
Date: Fri, 29 Dec 2023 15:22:12 +0000
Message-ID: <277481.rc1438301091@nixpkgs.nixlore.dev>
In-Reply-To: <277481.patch.df993bb5b618@nixpkgs.nixlore.dev>
References: <277481@nixpkgs.nixlore.dev> <277481.patch.df993bb5b618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277481#discussion_r1438301091
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/linearmouse/default.nix b/pkgs/os-specific/darwin/linearmouse/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p "$out/Applications/LinearMouse.app"
> +    cp -a ./. "$out/Applications/LinearMouse.app/"
> +  '';
> +
> +  meta = {
> +    description = "The mouse and trackpad utility for Mac.";

```suggestion
    description = "The mouse and trackpad utility for Mac";
```
