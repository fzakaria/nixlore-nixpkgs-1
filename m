From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] inter-nerdfont: init at 4.0
Date: Thu, 11 Jul 2024 15:36:12 +0000
Message-ID: <326331.rc1674241175@nixpkgs.nixlore.dev>
In-Reply-To: <326331.patch.45d14085614f@nixpkgs.nixlore.dev>
References: <326331@nixpkgs.nixlore.dev> <326331.patch.45d14085614f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326331#discussion_r1674241175
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inter-nerdfont/package.nix b/pkgs/by-name/in/inter-nerdfont/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    inherit (pkgs)
> +      fontforge
> +      nerd-font-patcher;
> +  };
> +
> +  meta = {
> +    homepage = "https://gitlab.com/mid_os/inter-nerdfont";
> +    description = "A NerdFont patch of the Inter font";

```suggestion
    description = "NerdFont patch of the Inter font";
```
