From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 15:24:00 +0000
Message-ID: <381453.c2654046077@nixpkgs.nixlore.dev>
In-Reply-To: <381453@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#issuecomment-2654046077
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I cannot build this PR with nixpkgs-review, because it appears it be borked on my system;
Could you run one of the [these commands](https://github.com/Mic92/nixpkgs-review?tab=readme-ov-file#usage) with `--post-result` or `--print-result`?

I can however confirm that I can build the package using `nix-build` for `python312Packages` and `python313Packages` on `aarch64-darwin`.
