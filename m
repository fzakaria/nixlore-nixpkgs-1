From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pshash: init at 0.1.14.6
Date: Sun, 12 Jan 2025 03:15:46 +0000
Message-ID: <371852.rc1912353875@nixpkgs.nixlore.dev>
In-Reply-To: <371852.patch.68937e3e06ec@nixpkgs.nixlore.dev>
References: <371852@nixpkgs.nixlore.dev> <371852.patch.68937e3e06ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371852#discussion_r1912353875
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    ghc app/Main.hs -no-keep-o-files -no-keep-hi-files -o pshash
> +  '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv pshash $out/bin/
> +  '';
> +  meta = {
> +    description = "A functional pseudo-hash password creation tool";

```suggestion
    description = "Functional pseudo-hash password creation tool";
```
See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
