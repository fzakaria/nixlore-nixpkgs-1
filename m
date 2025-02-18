From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mamba-cpp: init at 2.0.5
Date: Tue, 18 Feb 2025 11:56:48 +0000
Message-ID: <352030.c2665472233@nixpkgs.nixlore.dev>
In-Reply-To: <352030@nixpkgs.nixlore.dev>
References: <352030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352030#issuecomment-2665472233
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #381974:

> The critical libmamba mamba binary not found. message does not appear when the MAMBA_ROOT_PREFIX is set.

Setting this env var makes `nix run` work as expected:
```
$ MAMBA_ROOT_PREFIX=/tmp nix run github:nixos/nixpkgs/b53b83ac9a982a5b45c339a70dd9c97c5aae96dc#mamba-cpp
```
