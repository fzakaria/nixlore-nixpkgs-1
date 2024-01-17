From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] <lisp>.buildASDFSystem: allow overloading wrapLisp defaults
Date: Wed, 17 Jan 2024 18:21:25 +0000
Message-ID: <278664.c1896372580@nixpkgs.nixlore.dev>
In-Reply-To: <278664@nixpkgs.nixlore.dev>
References: <278664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278664#issuecomment-1896372580
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To override flags, I was using the flags parameter of [wrapLisp](https://nixos.org/manual/nixpkgs/stable/#lisp-adding-a-new-lisp):

```
pkgs.wrapLisp { pkg = sbcl; faslExt = "fasl"; flags = ["--dynamic-space-size" "4096"];
```

(just re-wrap the previous sbcl with new flags)
