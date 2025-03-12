From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Wed, 12 Mar 2025 15:53:01 +0000
Message-ID: <368929.rc1991806406@nixpkgs.nixlore.dev>
In-Reply-To: <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev> <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r1991806406
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/package.nix b/pkgs/by-name/al/albyhub/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  vendorHash = "sha256-Kc8R4SIb+XiWS01sHvISzL0b5tM2t0cJgae1ZnoNsIo=";
> +
> +  nativeBuildInputs = [
> +    fixup-yarn-lock
> +    nodejs
> +    yarn
> +    pkgs.gcc

```suggestion
    gcc
```
Though it is odd that you would need to include gcc here manually
