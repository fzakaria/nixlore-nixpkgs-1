From: "cristianoliveira" <cristianoliveira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: init at 0.0.34
Date: Mon, 28 Apr 2025 09:28:57 +0000
Message-ID: <402453.rc2063280268@nixpkgs.nixlore.dev>
In-Reply-To: <402453.rc2063234436@nixpkgs.nixlore.dev>
References: <402453@nixpkgs.nixlore.dev> <402453.rc2063234436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402453#discussion_r2063280268
X-GitHub-Login: cristianoliveira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "opencode";
> +    tag = "v${version}";
> +    hash = "sha256-EaspkL0TEBJEUU3f75EhZ4BOIvbneUKnTNeNGhJdjYE=";
> +  };
> +
> +  vendorHash = "sha256-cFzkMunPkGQDFhQ4NQZixc5z7JCGNI7eXBn826rWEvk=";
> +
> +  nativeBuildInputs = [ go_1_24 ];

I believe by using buildGo124Module, it is already injected in the environment 

https://github.com/NixOS/nixpkgs/blob/0d883311c38330f29217c422845559d53bec5e02/pkgs/top-level/all-packages.nix#L11446-L11449 

```suggestion
```
