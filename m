From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.28.4 -> 1.28.5
Date: Mon, 03 Feb 2025 10:35:43 +0000
Message-ID: <377845.rc1939155353@nixpkgs.nixlore.dev>
In-Reply-To: <377845.patch.057317724140@nixpkgs.nixlore.dev>
References: <377845@nixpkgs.nixlore.dev> <377845.patch.057317724140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377845#discussion_r1939155353
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
> @@ -18,7 +18,7 @@ python3Packages.buildPythonApplication {
>      owner = "mikf";
>      repo = "gallery-dl";
>      tag = "v${version}";
> -    hash = "sha256-bfE3QUu+ytxd4YkWxsnQ3hTEDE1OgJN8zJxSah2u08I=";
> +    hash = "sha256-kw7QBiwq+Mo8vNWmvWLz8U+IAHHvL4oWJY1IA8VBWQs=";

```suggestion
    hash = "sha256-wFQtpHkMPscrGhk5tNGc38rPHbFuoDMuvO50KYR+j9M=";
```
Did the `kw7QB` hash work before?
