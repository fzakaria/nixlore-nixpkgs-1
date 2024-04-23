From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor-utils: fix libapparmor.python cross-build
Date: Tue, 23 Apr 2024 10:02:15 +0000
Message-ID: <300404.c2071909436@nixpkgs.nixlore.dev>
In-Reply-To: <300404@nixpkgs.nixlore.dev>
References: <300404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300404#issuecomment-2071909436
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the binaries in the output seem to use python, and I assume they use `libapparmor.python` so it seems that it should be kept marked broken?
