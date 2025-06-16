From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: init at 0.25.2
Date: Mon, 16 Jun 2025 03:52:03 +0000
Message-ID: <417031.rc2148996678@nixpkgs.nixlore.dev>
In-Reply-To: <417031.patch.3cc753c6cebe@nixpkgs.nixlore.dev>
References: <417031@nixpkgs.nixlore.dev> <417031.patch.3cc753c6cebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417031#discussion_r2148996678
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-rpaOFmD/0/c5F6TIS7vGn7G3+rLOoBZKMW/HuzroUxM=";
> +  };
> +
> +  cargoHash = "sha256-agdhYEhhw3gMdZmYiQZVeLARkMsYQ/AWLTrpiaH0mtA=";
> +
> +  nativeBuildInputs = [
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```

Would be better
