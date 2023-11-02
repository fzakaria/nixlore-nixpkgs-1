From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix run .#jupyter-all` generates errors that make it unusable
Date: Thu, 02 Nov 2023 00:27:53 +0000
Message-ID: <264840.c1789874067@nixpkgs.nixlore.dev>
In-Reply-To: <264840@nixpkgs.nixlore.dev>
References: <264840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264840#issuecomment-1789874067
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround until this gets fixed, maybe you can use `jupyter-console`?

```shell
nix run --impure --expr 'with import ./. {}; jupyter-console.withSingleKernel your-kernel-definition'
```
