From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Wed, 10 Jan 2024 12:48:46 +0000
Message-ID: <279891.rc1447342389@nixpkgs.nixlore.dev>
In-Reply-To: <279891.r1813153501@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev> <279891.r1813153501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#discussion_r1447342389
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rosa/default.nix b/pkgs/applications/networking/cluster/rosa/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-TqUtORKH+Iv8mSJikI0GZ3MvTDsNm635x0mX6iKcDFQ=";
> +  };
> +
> +  # project has vendored deps
> +  vendorHash = null;
> +
> +  # Strip the final binary.

```suggestion
```
