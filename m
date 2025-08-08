From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] filebrowser-quantum: init at 0.7.10-beta
Date: Fri, 08 Aug 2025 05:22:44 +0000
Message-ID: <419206.rc2261962067@nixpkgs.nixlore.dev>
In-Reply-To: <419206@nixpkgs.nixlore.dev>
References: <419206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419206#discussion_r2261962067
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebrowser-quantum/package.nix b/pkgs/by-name/fi/filebrowser-quantum/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    pname = "filebrowser-quantum-frontend";
> +    inherit version src;
> +
> +    postPatch = ''
> +      cp ${./package-lock.json} package-lock.json
> +    '';
> +
> +    sourceRoot = "source/frontend";

```suggestion
    sourceRoot = "${src.name}/frontend";
```
