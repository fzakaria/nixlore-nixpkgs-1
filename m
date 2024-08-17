From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flameshot on Darwin
Date: Sat, 17 Aug 2024 02:39:36 +0000
Message-ID: <334739.c2294585574@nixpkgs.nixlore.dev>
In-Reply-To: <334739@nixpkgs.nixlore.dev>
References: <334739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334739#issuecomment-2294585574
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant excerpt:

```
Builder called die: Cannot wrap '/nix/store/fmngwkg2agaczxhdmvxy4crcarm0ac2b-flameshot-12.1.0-unstable-2024-08-02/bin/flameshot' because it is not an executable file
Backtrace:
10 assertExecutable /nix/store/x85m3xq81i5qcsmzsnhhj93xc56gcm9r-make-binary-wrapper-hook/nix-support/setup-hook
64 wrapProgramBinary /nix/store/x85m3xq81i5qcsmzsnhhj93xc56gcm9r-make-binary-wrapper-hook/nix-support/setup-hook
```
