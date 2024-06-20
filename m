From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Thu, 20 Jun 2024 23:01:13 +0000
Message-ID: <311795.c2181682737@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#issuecomment-2181682737
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news everyone! All of @paparodeo's concerns have been addressed. There are now stage0.nar.xz (1.8MB compressed, 5MB decompressed) and stage1.tar.xz (50MB compressed, 292MB decompressed). I was able to accomplish this by generating and committing a large list of unused files. I wasn't able to come up with a good method for doing it more generically, but this has the best savings anyway. I did verify that stdenv builds fine with the shrunken files.
