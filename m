From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsamplerate: 0.1.9 -> 0.2.2
Date: Wed, 03 Apr 2024 07:19:19 +0000
Message-ID: <299321.c2033740630@nixpkgs.nixlore.dev>
In-Reply-To: <299321@nixpkgs.nixlore.dev>
References: <299321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299321#issuecomment-2033740630
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on Darwin.

```
substitute(): ERROR: file 'examples/Makefile' does not exist
/nix/store/9lr46hvnsgd3nl5inm5sinxn6xa34nk9-stdenv-darwin/setup: line 140: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/gcsm8x9hfyzrb9sphp6sqxsnakl4ls2p-libsamplerate-0.2.2.drv' failed with exit code 1;
```

Edit: Dropping the `substituteInPlace` seems to work fine, builds up to `libopenmpt`.
