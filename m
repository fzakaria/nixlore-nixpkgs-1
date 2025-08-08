From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] filebrowser-quantum: init at 0.7.10-beta
Date: Fri, 08 Aug 2025 05:22:23 +0000
Message-ID: <419206.rc2261961648@nixpkgs.nixlore.dev>
In-Reply-To: <419206@nixpkgs.nixlore.dev>
References: <419206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419206#discussion_r2261961648
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebrowser-quantum/package.nix b/pkgs/by-name/fi/filebrowser-quantum/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  };
> +
> +in
> +buildGo124Module {
> +  pname = "filebrowser-quantum";
> +  inherit version src;
> +
> +  sourceRoot = "source/backend";

```suggestion
  sourceRoot = "${src.name}/backend";
```
