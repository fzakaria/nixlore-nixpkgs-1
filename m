From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gol: 0.2.0 -> 0.2.1
Date: Sat, 15 Mar 2025 22:08:38 +0000
Message-ID: <343757.rc1997352063@nixpkgs.nixlore.dev>
In-Reply-To: <343757.patch.0d2b5efccfaf@nixpkgs.nixlore.dev>
References: <343757@nixpkgs.nixlore.dev> <343757.patch.0d2b5efccfaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343757#discussion_r1997352063
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gol/package.nix b/pkgs/by-name/go/gol/package.nix
> @@ -8,16 +8,16 @@
> [...]
>    pname = "gol";
> -  version = "0.2.0";
> +  version = "0.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "clarisma";
>      repo = "gol-tool";
>      rev = version;

```suggestion
    tag = version;
```
