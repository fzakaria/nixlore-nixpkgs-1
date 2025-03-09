From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_12: 12.4 -> 12.8
Date: Sun, 09 Mar 2025 09:28:03 +0000
Message-ID: <386983.c2708756550@nixpkgs.nixlore.dev>
In-Reply-To: <386983@nixpkgs.nixlore.dev>
References: <386983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386983#issuecomment-2708756550
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a new version of onnxruntime 1.21.0 released yesterday - https://github.com/microsoft/onnxruntime/releases/tag/v1.21.0

I think we should update the onnxruntime package first and then return to this PR to see whether the build issue with CUDA 12.8 still persists.

I tried to update the package but hit some issues because the changed the cmake buildsystem a bit and now the build patches eigen.patch and nvcc-gsl.patch do not apply. :-/ I won't have time to dig into this deeper, so feel free to ping me in a onnxruntime update PR if anyone finds time to do this before I will have time again.
