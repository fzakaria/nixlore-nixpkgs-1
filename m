From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Tue, 16 Jul 2024 11:31:06 +0000
Message-ID: <326372.rc1679231117@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.7b9a81acb066@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.7b9a81acb066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1679231117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  jre' = jre17_minimal.override {
> +    modules = [
> +      "java.base"
> +      "java.desktop"
> +      "java.logging"
> +      "java.sql"
> +    ];
> +  };

```suggestion
  jre' = libreoffice.unwrapped.jre;
```
