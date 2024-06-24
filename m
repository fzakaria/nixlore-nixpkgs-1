From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Mon, 24 Jun 2024 10:54:48 +0000
Message-ID: <316431.rc1650820325@nixpkgs.nixlore.dev>
In-Reply-To: <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev> <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#discussion_r1650820325
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerjython/package.nix b/pkgs/by-name/ti/tigerjython/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  # Tests need a DISPLAY
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://www.tigerjython.com";
> +    downloadPage = "https://tigerjython.ch/en/products/download";
> +    description = "TigerJython is a simple development environment for programming in Python.";

```suggestion
    description = "Simple development environment for programming in Python";
```
`meta.description` shouldn't have the package name in it, if possible. It also shouldn't have a `.` at the end.
