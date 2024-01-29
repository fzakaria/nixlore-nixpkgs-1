From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Mon, 29 Jan 2024 21:05:45 +0000
Message-ID: <283592.c1915565501@nixpkgs.nixlore.dev>
In-Reply-To: <283592@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#issuecomment-1915565501
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank from the log you posted

```
angband> checking for X... libraries /usr/X11/lib, headers /usr/X11/include
```

check if those paths exist on your system, if so, that may mean configure script tries to make the toolchain hold dependencies outside of the Nix ecosystem, which is  **very** bad and needs to be fixed
