From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `13bb3040`
Date: Mon, 21 Oct 2024 01:09:24 +0000
Message-ID: <350117.c2425356245@nixpkgs.nixlore.dev>
In-Reply-To: <350117@nixpkgs.nixlore.dev>
References: <350117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350117#issuecomment-2425356245
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nom build -f "<nixpkgs>" -I "nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz" --arg config "{ config.cudaSupport = true; config.allowUnfree = true; }" --print-out-paths python3Packages.triton
/nix/store/m68xm8gyf282m79hf1phl6z4n6bz4xgd-python3.12-triton-3.1.0
```
