From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: prefix libPath with lib in manifest builder
Date: Tue, 12 Dec 2023 20:43:51 +0000
Message-ID: <273779.c1852783319@nixpkgs.nixlore.dev>
In-Reply-To: <273779@nixpkgs.nixlore.dev>
References: <273779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273779#issuecomment-1852783319
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is in master. `cuda 11.8` only has a single redistrib entry for `cuda_compat` which is `linux-aarch64`. So it fails trying to select a non-existent `linux-x86_64` key.
