From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: prefix libPath with lib in manifest builder
Date: Tue, 12 Dec 2023 20:45:50 +0000
Message-ID: <273779.c1852785629@nixpkgs.nixlore.dev>
In-Reply-To: <273779@nixpkgs.nixlore.dev>
References: <273779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273779#issuecomment-1852785629
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue is in master. `cuda 11.8` only has a single redistrib entry for `cuda_compat` which is `linux-aarch64`. So it fails trying to select a non-existent `linux-x86_64` key.

Do you know if `ofborg-eval` is triggered against whatever `master` is when it runs, or if the commit is the ancestor of the PR branch and `master`?
