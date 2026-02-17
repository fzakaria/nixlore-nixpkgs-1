From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-ssh: enable auto-update
Date: Tue, 17 Feb 2026 22:31:05 +0000
Message-ID: <384200.rc2819384185@nixpkgs.nixlore.dev>
In-Reply-To: <384200.patch.0867f86054ba@nixpkgs.nixlore.dev>
References: <384200@nixpkgs.nixlore.dev> <384200.patch.0867f86054ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384200#discussion_r2819384185
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-ssh/default.nix b/pkgs/development/hare-third-party/hare-ssh/default.nix
> @@ -2,32 +2,40 @@
> [...]
> +  inherit version;
>  
>    src = fetchFromSourcehut {
>      owner = "~sircmpwn";
>      repo = "hare-ssh";
> -    rev = "c6a39e37ba4a42721594e0a907fe016f8e2198a8";
> -    hash = "sha256-I43TLPoImBsvkgV3hDy9dw0pXVt4ezINnxFtEV9P2/M=";
> +    rev = version;

```suggestion
    tag = version;
```
