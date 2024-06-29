From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ebpf-exporter: init at 2.4.2 and add module
Date: Sat, 29 Jun 2024 17:45:42 +0000
Message-ID: <301253.rc1659917702@nixpkgs.nixlore.dev>
In-Reply-To: <301253.patch.61c3f916a719@nixpkgs.nixlore.dev>
References: <301253@nixpkgs.nixlore.dev> <301253.patch.61c3f916a719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301253#discussion_r1659917702
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix b/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    repo = "ebpf_exporter";
> +    sha256 = "sha256-quIFF0e8O/RagwqVQJrWGV8BRHErevvMJRZ3H0vbWDo=";
> +  };
> +
> +  vendorHash = "sha256-2PokkJjsDKdM6QZq/qbZ9DOeeIWUsTbShmnop70xJhM=";
> +
> +  postPatch = ''
> +    substituteInPlace examples/Makefile \

Why exactly are examples compiled in?
