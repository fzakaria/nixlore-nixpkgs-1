From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Remove built-in composable_kernel headers search path
Date: Wed, 14 May 2025 02:22:59 +0000
Message-ID: <406716.c2878445218@nixpkgs.nixlore.dev>
In-Reply-To: <406716@nixpkgs.nixlore.dev>
References: <406716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406716#issuecomment-2878445218
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, basically, it's needed to remove composable_kernel as third_party, added dependency in rocmtoolkit_joined (rocmPackages.composable_kernel), then nixpkgs-review should pass. IDK why the package been built successfully on my configuration (maybe, because I set up rocm package bundle in /opt/rocm).
