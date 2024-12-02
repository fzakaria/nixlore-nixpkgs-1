From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buckets: init at 0.75.0
Date: Mon, 02 Dec 2024 11:43:25 +0000
Message-ID: <346573.rc1865706030@nixpkgs.nixlore.dev>
In-Reply-To: <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
References: <346573@nixpkgs.nixlore.dev> <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346573#discussion_r1865706030
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ kmogged ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    mainProgram = "buckets";
> +    broken = !stdenv.hostPlatform.isLinux;

```suggestion
```
Not needed with the platforms above.
