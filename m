From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.llvmPackages: document adding a patch
Date: Thu, 24 Apr 2025 11:43:34 +0000
Message-ID: <400854.c2827321820@nixpkgs.nixlore.dev>
In-Reply-To: <400854@nixpkgs.nixlore.dev>
References: <400854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400854#issuecomment-2827321820
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that getVersionFile is basically only used in a single file, wouldn't it make more sense for the documentation to be in a comment in that file?

It's used in a bunch of files, but defined in one. I think it could make sense to move documentation for it to the comment, but I feel like the README is an equally good place.
