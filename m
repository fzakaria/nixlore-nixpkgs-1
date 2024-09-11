From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] httptoolkit{,-server}: init at 1.19.0
Date: Wed, 11 Sep 2024 21:17:33 +0000
Message-ID: <322432.rc1755638383@nixpkgs.nixlore.dev>
In-Reply-To: <322432.patch.457e409607d8@nixpkgs.nixlore.dev>
References: <322432@nixpkgs.nixlore.dev> <322432.patch.457e409607d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322432#discussion_r1755638383
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httptoolkit-server/package.nix b/pkgs/by-name/ht/httptoolkit-server/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +    inherit nodeDatachannelPrebuilt;
> +  };
> +  meta = {
> +    description = "Backend for HTTP Toolkit";
> +    homepage = "https://httptoolkit.com/";
> +    license = lib.licenses.agpl3Plus;
> +    mainProgram = "httptoolkit-server";
> +    maintainers = with lib.maintainers; [ tomasajt ];

```suggestion
    maintainers = with lib.maintainers; [ tomasajt ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin" 
      "aarch64-darwin"
    ];
```
