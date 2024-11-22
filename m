From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbg: init at 0.6.0
Date: Fri, 22 Nov 2024 11:11:19 +0000
Message-ID: <352093.rc1853748791@nixpkgs.nixlore.dev>
In-Reply-To: <352093.patch.223ff708c112@nixpkgs.nixlore.dev>
References: <352093@nixpkgs.nixlore.dev> <352093.patch.223ff708c112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352093#discussion_r1853748791
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termbg/package.nix b/pkgs/by-name/te/termbg/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  meta = {
> +    description = "A Rust library for terminal background color detection";

```suggestion
    description = "Program for terminal background color detection";
```
This only packages the binary.
