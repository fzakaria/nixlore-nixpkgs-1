From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_11_0.autoAddCudaCompatRunpath.libcudaPath: fix the eval
Date: Tue, 13 May 2025 15:31:22 +0000
Message-ID: <406668.c2876988780@nixpkgs.nixlore.dev>
In-Reply-To: <406668@nixpkgs.nixlore.dev>
References: <406668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406668#issuecomment-2876988780
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a package is marked as broken or is on an unsupported platform, should we expect arbitrary attributes of that package to evaluate?
