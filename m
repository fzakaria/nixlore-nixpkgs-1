From: "lfdominguez" <lfdominguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Sat, 15 Feb 2025 18:07:05 +0000
Message-ID: <375730.c2661028795@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2661028795
X-GitHub-Login: lfdominguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the error is (on 24.11 and driver 570.86.16):
```
./nvpd_rpc.h:9:10: fatal error: 'rpc/rpc.h' file not found
```
I think related to removing a dependency of pkg-config because:
```
nvidia-open> /nix/store/gwgqdl0242ymlikq9s9s62gkp5cvyal3-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
```

Issue related https://github.com/NixOS/nixpkgs/issues/378971
