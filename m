From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.25.0 -> 1.26.0
Date: Thu, 20 Jun 2024 18:05:17 +0000
Message-ID: <317826.c2181252075@nixpkgs.nixlore.dev>
In-Reply-To: <317826@nixpkgs.nixlore.dev>
References: <317826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317826#issuecomment-2181252075
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I just didn't have time to post the log yesterday. Qtbase is failing when I overlay libinput from this fork https://gist.github.com/Janik-Haag/eadb2bc3acf8cd8b20c0fb613a82c641

This is the overlay I'm using:
```nix
      (final: prev: {
        libinput = (import sources.libinput { }).libinput;
      })
```
sources.libinput gets pulled from https://github.com/trofi/nixpkgs/tree/libinput-update
