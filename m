From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: pkgs{compressDrv,compressDrvWeb} improve clarity
Date: Mon, 05 Aug 2024 12:11:10 +0000
Message-ID: <332466.c2268923743@nixpkgs.nixlore.dev>
In-Reply-To: <332466@nixpkgs.nixlore.dev>
References: <332466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332466#issuecomment-2268923743
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@motiejus Somwething i missed in the initial pr:

Why do you need `...` ?
```{ formats, compressors, ... }:```

It is not possible to access the 'rest' arguments, and they are not forwarded to anything. Thus calling the function, with superfluous arguments will not result in an error.
