From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: wrap llvmPackages when using LLVM with callPackage
Date: Mon, 29 Jul 2024 05:44:32 +0000
Message-ID: <330754.c2254991619@nixpkgs.nixlore.dev>
In-Reply-To: <330754@nixpkgs.nixlore.dev>
References: <330754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330754#issuecomment-2254991619
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you test the eval?

`nix repl`. I just looked at my repl history and it seemed I wrongfully assumed the fix worked fully because I am used to the Nixpkgs LLVM WS flake automatically using `pkgsLLVM` with `legacyPackages`. I can finish up this fix easily.
