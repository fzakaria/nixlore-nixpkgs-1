From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.31.0 -> 1.32.2
Date: Fri, 24 May 2024 06:38:16 +0000
Message-ID: <313092.c2128687660@nixpkgs.nixlore.dev>
In-Reply-To: <313092@nixpkgs.nixlore.dev>
References: <313092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313092#issuecomment-2128687660
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you get that hash? I get a mismatch when running nixpkgs-review on this PR or when I checkout this PR and try to build `buf`:
```
error: hash mismatch in fixed-output derivation '/nix/store/nhn7sz52wqr1ghrki1mdf0clddgh2pkv-source.drv':                                                                                                         
         specified: sha256-ONeYEfiEy7I2uHZ51n1gdm4iAfz/z8ZvPUfvmX7dd34=                                                                                                                                           
            got:    sha256-BnyFx0FphRmqBRvmPrFScU4/lOjQHO79oeO1JysJEE8= 
```
