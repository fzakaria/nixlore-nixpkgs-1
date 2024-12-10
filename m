From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/waagent: init module
Date: Tue, 10 Dec 2024 11:44:48 +0000
Message-ID: <362101.c2531340209@nixpkgs.nixlore.dev>
In-Reply-To: <362101@nixpkgs.nixlore.dev>
References: <362101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362101#issuecomment-2531340209
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how to test this, but everything LGTM
> 
> Should probably have someone else actually test it before a merge, though :p

I did some quick tests on my existing Azure VM and made sure it is compatible with existing configurations.

If anyone is interested one can fork [codgician:azure-aarch64-nixos](https://github.com/codgician/azure-aarch64-nixos) and change the flake's nixpkgs input to the branch of this PR for generating a new vhdx to upload and validate with new Azure VM.
