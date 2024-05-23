From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 23 May 2024 03:04:57 +0000
Message-ID: <311836.rc1610904451@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1606050922@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1606050922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1610904451
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/source.nix b/pkgs/os-specific/bsd/openbsd/pkgs/source.nix
> @@ -0,0 +1,8 @@
> +{ fetchFromGitHub }:
> +
> +fetchFromGitHub {
> +  owner = "openbsd";
> +  repo = "src";
> +  rev = "19e99d061340840dc52e10ae9c02d78a0a455689";
> +  sha256 = "1061vb5m7k7q502bqsfrnnszjv9v66m0ksg5jka5jsdn6qa0fd9n";
> +}

We're having trouble fetching this, e.g. 

```bash
cvs -d :pserver:anoncvs@anoncvs4.usa.openbsd.org:/cvs checkout -rOPENBSD_7_5 -P src
```
(with a shell with `openssh` `cvs` `inetutils`) is not working.
