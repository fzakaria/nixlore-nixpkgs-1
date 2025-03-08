From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_12: 12.4 -> 12.8
Date: Sat, 08 Mar 2025 09:58:12 +0000
Message-ID: <386983.c2708179647@nixpkgs.nixlore.dev>
In-Reply-To: <386983@nixpkgs.nixlore.dev>
References: <386983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386983#issuecomment-2708179647
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having CUDA 12.8 would be useful by itself (e.g. for Blackwell support), maybe it's better to make this available already without changing `cudaPackages_12`?

CUDA 12.8 is already in master - this PR is only about changing the `cudaPackages_12`

> If CUDA 12.6 does not have these issues, mayb it could be the default for `cudaPackages_12` in the meanwhile?

Another option might be to set onnxruntime to use CUDA 12.6 while the rest uses CUDA 12.8? Or is this is something we do not want?
