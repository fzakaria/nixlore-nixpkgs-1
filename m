From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarchiver: 0.5.4.22 -> 0.5.4.23
Date: Fri, 01 Mar 2024 11:11:11 +0000
Message-ID: <292520.rc1508843252@nixpkgs.nixlore.dev>
In-Reply-To: <292520.patch.be35df22e7eb@nixpkgs.nixlore.dev>
References: <292520@nixpkgs.nixlore.dev> <292520.patch.be35df22e7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292520#discussion_r1508843252
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/xarchiver/default.nix b/pkgs/tools/archivers/xarchiver/default.nix
> @@ -2,14 +2,14 @@
> [...]
>    pname = "xarchiver";
>  
>    src = fetchFromGitHub {
>      owner = "ib";
>      repo = "xarchiver";
>      rev = version;
> -    sha256 = "sha256-wB1l1OcLK9rh6cpcDprXZBXLXRSwBFV9aueBI57kjJI=";
> +    sha256 = "sha256-aNUpuePU6nmrralp+j8GgVPuxv9ayRVoKicPZkC4nTE=";

```suggestion
    hash = "sha256-aNUpuePU6nmrralp+j8GgVPuxv9ayRVoKicPZkC4nTE=";
```
