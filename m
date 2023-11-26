From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-pass: init at 23.1.2
Date: Sun, 26 Nov 2023 01:08:49 +0000
Message-ID: <269769.rc1405283561@nixpkgs.nixlore.dev>
In-Reply-To: <269769.patch.76c0d6b39b40@nixpkgs.nixlore.dev>
References: <269769@nixpkgs.nixlore.dev> <269769.patch.76c0d6b39b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269769#discussion_r1405283561
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/wofi-pass.nix b/pkgs/tools/security/pass/wofi-pass.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -Dm755 wofi-pass -t $out/bin
> +    install -Dm755 wofi-pass.conf -t $out/share/doc/wofi-pass

```suggestion
    install -Dm755 wofi-pass.conf -t $out/share/doc/wofi-pass.conf
```
