From: "taketwo" <taketwo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo Building Wrong Package
Date: Fri, 21 Mar 2025 12:05:05 +0000
Message-ID: <391726.c2743177460@nixpkgs.nixlore.dev>
In-Reply-To: <391726@nixpkgs.nixlore.dev>
References: <391726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391726#issuecomment-2743177460
X-GitHub-Login: taketwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand what this has to do with old version parsing. I'm asking `nix-env` to install `cargo` and I get an unrelated package:

```bash
$ nix-env -i cargo
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: 'opensycl' has been renamed to 'adaptivecpp'
evaluation warning: 'opensyclWithRocm ' has been renamed to 'adaptivecppWithRocm '
evaluation warning: qt6Packages.stdenv is deprecated. Use stdenv instead.
installing 'cargo-3ds-0.1.3'
building '/nix/store/abd87kak2b5lns59j7r5rqzqr18xahll-user-environment.drv'...
```
