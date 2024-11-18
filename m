From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: use `$SDKROOT` to fix Darwin static
Date: Mon, 18 Nov 2024 19:07:48 +0000
Message-ID: <357042.c2483886056@nixpkgs.nixlore.dev>
In-Reply-To: <357042@nixpkgs.nixlore.dev>
References: <357042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357042#issuecomment-2483886056
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the first `compiler-rt` of the bootstrap builds and this should fix eval, so merging.
