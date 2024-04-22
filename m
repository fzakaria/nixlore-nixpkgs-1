From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmfr: fix build failure for B7-rc1
Date: Mon, 22 Apr 2024 11:48:26 +0000
Message-ID: <305018.c2069192447@nixpkgs.nixlore.dev>
In-Reply-To: <305018@nixpkgs.nixlore.dev>
References: <305018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305018#issuecomment-2069192447
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @j-brn Wondering if we should re-generate the patchfile rather than removing it outright, given it was for kernel 6.4 compat.

@gmemstr No need, the contents of the patch match https://github.com/gnif/LookingGlass/commit/e32b292cc1ba089db6ed28e4d5eb0fc8cc4c2235, which is already included in the new version
