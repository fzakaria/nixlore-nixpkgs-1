From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: use finalAttrs pattern
Date: Sun, 16 Mar 2025 17:33:09 +0000
Message-ID: <390437.rc1997668118@nixpkgs.nixlore.dev>
In-Reply-To: <390437.rc1997667862@nixpkgs.nixlore.dev>
References: <390437@nixpkgs.nixlore.dev> <390437.rc1997667862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390437#discussion_r1997668118
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
> @@ -14,14 +14,14 @@
> [...]
>    pname = "aerc";
>    version = "0.20.1";
>  
>    src = fetchFromSourcehut {
>      owner = "~rjarry";
>      repo = "aerc";
> -    rev = version;
> +    rev = finalAttrs.version;

`fetchFromSourcehut` doesn't support this, unfortunately
