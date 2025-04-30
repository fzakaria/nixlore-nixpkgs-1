From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goframe-gf: init at 2.9.3
Date: Wed, 30 Apr 2025 12:16:47 +0000
Message-ID: <402425.rc2068543521@nixpkgs.nixlore.dev>
In-Reply-To: <402425@nixpkgs.nixlore.dev>
References: <402425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402425#discussion_r2068543521
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goframe-cli/package.nix b/pkgs/by-name/go/goframe-cli/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "gf is a powerful CLI tool for building GoFrame application with convenience.";

```suggestion
    description = "gf is a powerful CLI tool for building GoFrame application with convenience";
```
