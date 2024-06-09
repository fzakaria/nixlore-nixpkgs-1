From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: atticd
Date: Sun, 09 Jun 2024 11:29:59 +0000
Message-ID: <317732.c2156453938@nixpkgs.nixlore.dev>
In-Reply-To: <317732@nixpkgs.nixlore.dev>
References: <317732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317732#issuecomment-2156453938
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems though, as if `attic-server` does not build  in hydra under `aarch64-linux`:
```
[jzbor@desktop-i5] ~ hydra-check attic-server --channel 24.05 --arch aarch64-linux             
Build Status for nixpkgs.attic-server.aarch64-linux on 24.05
⚠ This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.
```
