From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Tue, 24 Jun 2025 02:07:22 +0000
Message-ID: <380842.rc2162823953@nixpkgs.nixlore.dev>
In-Reply-To: <380842.patch.02790366caaf@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev> <380842.patch.02790366caaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#discussion_r2162823953
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -27,6 +27,8 @@
>    tzdata,
>    which,
>    zlib,
> +  # Configuration
> +  withRepl ? stdenv.hostPlatform.isx86_64

```suggestion
  withRepl ? stdenv.hostPlatform.isx86_64,
```

treefmt is failing https://github.com/NixOS/nixpkgs/actions/runs/15839197758/job/44648675296?pr=380842
