From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-backgroundremoval fails to build with CUDA enabled
Date: Sat, 21 Jun 2025 08:45:11 +0000
Message-ID: <335605.c2993466890@nixpkgs.nixlore.dev>
In-Reply-To: <335605@nixpkgs.nixlore.dev>
References: <335605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335605#issuecomment-2993466890
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked, thanks!

`cmakeFlags = originalAttrs.cmakeFlags ++ [ "-DCUDA_TOOLKIT_ROOT_DIR=${pkgs.cudaPackages.cudatoolkit}" ];`
