From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains GoLand: Delve Debugger Segfaults
Date: Tue, 03 Dec 2024 07:57:47 +0000
Message-ID: <331479.c2513794813@nixpkgs.nixlore.dev>
In-Reply-To: <331479@nixpkgs.nixlore.dev>
References: <331479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331479#issuecomment-2513794813
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just tested the current GoLand version from unstable where this issue seems to be resolved. Executing the shipped `dlv` binary does not segfault anymore and after removing the `-Ddlv.path` configuration, GoLand was still able to debug after restarting the IDE.

```
readlink $(which goland)
/nix/store/50d662bdxqqhj7nzqljbr528ga3c9mzi-goland-2024.3/bin/goland
$ goland --version
GoLand 2024.3
Build #GO-243.21565.208
```
