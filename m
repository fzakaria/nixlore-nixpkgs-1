From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune-lsp: 16.0.0 -> 17.1.1
Date: Mon, 12 Aug 2024 20:18:09 +0000
Message-ID: <302761.rc1714320926@nixpkgs.nixlore.dev>
In-Reply-To: <302761.patch.fd77255de410@nixpkgs.nixlore.dev>
References: <302761@nixpkgs.nixlore.dev> <302761.patch.fd77255de410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302761#discussion_r1714320926
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakoune-lsp/package.nix b/pkgs/by-name/ka/kakoune-lsp/package.nix
> @@ -1,34 +1,37 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-d4Tc6iYp20uOKMd+T2LhWgXWZzvzq1E+VWqjhhiIiHE=";
> +    sha256 = "sha256-uXKquAjfytUn/Q0kx+0BGRQTkVMQ9rMRnTCy622upag=";
>    };

- https://github.com/NixOS/nixpkgs/issues/277994
- https://github.com/NixOS/nixpkgs/issues/310373

```suggestion
  src = fetchFromGitHub {
    owner = "kakoune-lsp";
    repo = "kakoune-lsp";
    rev = "v${version}";
    hash = "sha256-XBH2pMDiHJNXrx90Lt0IcsbMFUM+X7GAHgiHpdlIdR4=";
  };
```
