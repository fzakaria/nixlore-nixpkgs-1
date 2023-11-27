From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: bump the default 11 -> 12
Date: Mon, 27 Nov 2023 20:06:18 +0000
Message-ID: <269639.c1828509216@nixpkgs.nixlore.dev>
In-Reply-To: <269639@nixpkgs.nixlore.dev>
References: <269639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269639#issuecomment-1828509216
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TensorRT still works as of commit c32e6209f3d96e839bbdc7e97d7108ac455ac4bd.  Python 3.10 is still the latest version that TensorRT supports.  (If I try to use `python311`, the TensorRT derivation fails to build because there is no corresponding wheel file in the TensorRT tarball.)
