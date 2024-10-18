From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Fri, 18 Oct 2024 06:43:06 +0000
Message-ID: <338470.rc1805956557@nixpkgs.nixlore.dev>
In-Reply-To: <338470.patch.0ffaf9bfca26@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev> <338470.patch.0ffaf9bfca26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#discussion_r1805956557
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +      mkdir -p $out/lib
> +      cp $out/usr/local/lib/libbolt-plugin.so $out/lib
> +    '';
> +  });
> +in
> +buildFHSEnv {
> +  name = bolt.name;
> +

```suggestion
  version = bolt.version;
```
