From: "bartman" <bartman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vim-language-server
Date: Sat, 08 Feb 2025 22:02:07 +0000
Message-ID: <380470.c2645959393@nixpkgs.nixlore.dev>
In-Reply-To: <380470@nixpkgs.nixlore.dev>
References: <380470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380470#issuecomment-2645959393
X-GitHub-Login: bartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to find the last built that worked on aarch64, using hydra.

https://hydra.nixos.org/build/286007433#tabs-details

and I tried...

```
nix copy --from https://cache.nixos.org/ /nix/store/yzh4pl7rfbc6lmhhlfq3gxjcxyibw48z-vim-language-server-2.3.1
```

anyone reading this: do you know how I can modify my home.nix to use this version?
