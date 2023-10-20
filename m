From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devdash: init at 0.5.0
Date: Fri, 20 Oct 2023 20:42:49 +0000
Message-ID: <262336.rc1367469190@nixpkgs.nixlore.dev>
In-Reply-To: <262336.patch.65134c4b7fa4@nixpkgs.nixlore.dev>
References: <262336@nixpkgs.nixlore.dev> <262336.patch.65134c4b7fa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262336#discussion_r1367469190
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devdash/package.nix b/pkgs/by-name/de/devdash/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "devdash";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-RUPpgMVl9Cm8uhztdfKnuQ6KdMn9m9PewlT59NnTSiY=";
> +  };
> +
> +  vendorHash = "sha256-xuc8rAkyCInNFxs5itwabqBe4CPg/sAuhcTJsapx7Q8=";
> +
> +  ldFlags = [

```suggestion
  ldflags = [
```

I can't seem to find a single definition using the camelCased version. The manual documents [this](https://nixos.org/manual/nixpkgs/stable/#var-go-ldflags) however. Is it even needed?
