From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Thu, 27 Jun 2024 04:57:00 +0000
Message-ID: <316536.c2193697782@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2193697782
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ToasterUwU, yea honestly not sure. Have been doing a bit of testing today, I have confirmed that the `chromedriver` binary is the correct Linux one when run on a Linux machine, also going to check and make sure the operating system checks in the undetected-chromedriver python package itself are correct. Will update when I do. It appears that the patching logic shouldn't be different based on OS, but who knows. Either way will keep trying to debug. 

A sidebar: what is the easiest way to debug something like this ?? So far I have just been using `nix develop` with a test flake that takes `nixpkgs` input from my local repo, and just builds a dev shell with `python3.withPackages ... undetected-chromedriver`, but if you know a better way, please do let me know. The way I have been doing it doesn't have the same effect as actually running `nix develop ./path-to-flake#undetected-chromedriver`, but I can't get that command working because it's a Python package, rather than a top level package.

Thanks for your help !
