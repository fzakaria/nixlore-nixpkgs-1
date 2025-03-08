From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_12: 12.4 -> 12.8
Date: Sat, 08 Mar 2025 08:11:59 +0000
Message-ID: <386983.c2708132151@nixpkgs.nixlore.dev>
In-Reply-To: <386983@nixpkgs.nixlore.dev>
References: <386983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386983#issuecomment-2708132151
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having CUDA 12.8 would be useful by itself (e.g. for Blackwell support), maybe it's better to make this available already without changing `cudaPackages_12`? Then anyone who needs 12.8 for anything outside `onnxruntime` can get it, but there will still be time to resolve the `onnxruntime` issues.

If CUDA 12.6 does not have these issues, mayb it could be the default for `cudaPackages_12` in the meanwhile?
