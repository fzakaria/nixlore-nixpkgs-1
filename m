From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprocs: 0.7.1 -> 0.7.2
Date: Tue, 21 Jan 2025 07:26:34 +0000
Message-ID: <375444.rc1923190356@nixpkgs.nixlore.dev>
In-Reply-To: <375444.patch.7562f48a27b2@nixpkgs.nixlore.dev>
References: <375444@nixpkgs.nixlore.dev> <375444.patch.7562f48a27b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375444#discussion_r1923190356
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprocs/package.nix b/pkgs/by-name/mp/mprocs/package.nix
> @@ -2,27 +2,31 @@
> [...]
> +  version = "0.7.2";
>  
>    src = fetchFromGitHub {
>      owner = "pvolok";
>      repo = "mprocs";
>      tag = "v${version}";
> -    sha256 = "sha256-gK2kgc0Y0s1xys+pUadi8BhGeYxtyKRhNycCoqftmDI=";
> +    sha256 = "sha256-bNA+P6Mnhxi6YH5gAUwvAPN7STUvwDnU/r/ZBYwzgrw=";

```suggestion
    hash = "sha256-bNA+P6Mnhxi6YH5gAUwvAPN7STUvwDnU/r/ZBYwzgrw=";
```
