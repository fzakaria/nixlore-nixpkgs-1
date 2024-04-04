From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold with libtbb version 2021.9.0 or older is unstable
Date: Thu, 04 Apr 2024 19:24:31 +0000
Message-ID: <301387.c2038047042@nixpkgs.nixlore.dev>
In-Reply-To: <301387@nixpkgs.nixlore.dev>
References: <301387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301387#issuecomment-2038047042
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to replicate. I'm on commit 436699dfba91838008ad7f3e9f750ee5b0ffbe31.

```
$ nix build  --impure --expr "with import ./. {}; hyprland.override { stdenv = useMoldLinker llvmPackages.stdenv; }" -L
$ realpath result
/nix/store/130pm4fq02sxvzi9ms2ka3mylw5zvg08-hyprland-0.37.1
```
