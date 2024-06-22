From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: bambu-studio, orca-sclicer: update
Date: Sat, 22 Jun 2024 14:41:15 +0000
Message-ID: <321685.c2184057120@nixpkgs.nixlore.dev>
In-Reply-To: <321685@nixpkgs.nixlore.dev>
References: <321685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321685#issuecomment-2184057120
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile fails for me with the same error as @kirillrdy reported. Looks like upstream libslic3r had the same issue a while ago, which was apparently fixed: https://github.com/prusa3d/PrusaSlicer/pull/11154
But the relevant file in our build still uses the old version.
