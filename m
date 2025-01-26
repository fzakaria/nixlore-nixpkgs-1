From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.rocblas
Date: Sun, 26 Jan 2025 13:52:50 +0000
Message-ID: <376930.c2614434126@nixpkgs.nixlore.dev>
In-Reply-To: <376930@nixpkgs.nixlore.dev>
References: <376930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376930#issuecomment-2614434126
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying my comment here: https://github.com/NixOS/nixpkgs/pull/375850#issuecomment-2608437280

> The log output of the `rocblas` build is full of output produced by this line (probably not from that exact commit though): https://github.com/ROCm/hipBLASLt/blob/a11ccf64efcd818106dbe37768f69dfcc0a7ff22/tensilelite/Tensile/SolutionStructs.py#L1297

I suspect that the cause of this is still https://github.com/NixOS/nixpkgs/pull/323869, same as for https://github.com/NixOS/nixpkgs/issues/375745
