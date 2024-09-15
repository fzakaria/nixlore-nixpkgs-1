From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_{10*,11*}: warn about upcoming removal
Date: Sun, 15 Sep 2024 20:23:37 +0000
Message-ID: <342112.c2351780475@nixpkgs.nixlore.dev>
In-Reply-To: <342112@nixpkgs.nixlore.dev>
References: <342112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342112#issuecomment-2351780475
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the guard to make sure this doesn’t break eval doesn’t work for ofborg. Looking into it.
