From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.dlib segfault
Date: Fri, 01 Mar 2024 19:48:37 +0000
Message-ID: <277004.c1973815692@nixpkgs.nixlore.dev>
In-Reply-To: <277004@nixpkgs.nixlore.dev>
References: <277004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277004#issuecomment-1973815692
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa the original issue was fixed, but this PR might have introduced [a bug](https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1906549123), specifically

> Also a big thing I notice is when I run sudo howdy test, the process just completely lock up if it sees my face at any point. Killing .howdy-wrapped and all python3 instances will make the entire process die and free up the camera again. It looks like there's a python process that gets left behind and it'll just continuously run forever.. really unsure what's causing it

Unsure whether the above PR is at fault or something else, and I don't know where to start debugging.
