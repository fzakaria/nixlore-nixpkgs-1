From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-cli: add fish completion
Date: Tue, 06 Feb 2024 20:56:22 +0000
Message-ID: <285364.rc1480530750@nixpkgs.nixlore.dev>
In-Reply-To: <285364.patch.a6224e70a84d@nixpkgs.nixlore.dev>
References: <285364@nixpkgs.nixlore.dev> <285364.patch.a6224e70a84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285364#discussion_r1480530750
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-cli/package.nix b/pkgs/by-name/gr/graphite-cli/package.nix
> @@ -28,6 +30,7 @@ buildNpmPackage rec {
>    postInstall = ''
>      installShellCompletion --cmd gt \
>        --bash <($out/bin/gt completion) \
> +      --fish <(GT_PAGER= $out/bin/gt fish) \

```suggestion
      --fish <($out/bin/gt fish) \
```
doesn't seem necessary
