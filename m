From: "Nishimara" <Nishimara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wush: init at 0.1.2
Date: Sat, 31 Aug 2024 15:30:44 +0000
Message-ID: <338382.rc1739750533@nixpkgs.nixlore.dev>
In-Reply-To: <338382.patch.3643aa216202@nixpkgs.nixlore.dev>
References: <338382@nixpkgs.nixlore.dev> <338382.patch.3643aa216202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338382#discussion_r1739750533
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wush/package.nix b/pkgs/by-name/wu/wush/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "coder";
> +    repo = "wush";
> +    rev = "v${version}";
> +    hash = "sha256-r6LKEL9GxyiyQgM4AuLU/FcmYKOCg7EZDmAZQznCx8E=";
> +  };
> +
> +  vendorHash = "sha256-e1XcoiJ55UoSNFUto6QM8HrQkkrBf8sv4L9J+7Lnu2I=";
> +

```suggestion
ldflags = [
  "-s -w -X main.version=${version}"
];
```
