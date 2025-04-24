From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.llvmPackages: document adding a patch
Date: Thu, 24 Apr 2025 11:15:18 +0000
Message-ID: <400854.r2790704086@nixpkgs.nixlore.dev>
In-Reply-To: <400854@nixpkgs.nixlore.dev>
References: <400854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400854#pullrequestreview-2790704086
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that getVersionFile is basically only used in a single file, wouldn't it make more sense for the documentation to be in a comment in that file? That way, it's more likely somebody looking to add a patch would find it — I certainly wouldn't think to look in the manual for explanation of an (almost) single-file function.
