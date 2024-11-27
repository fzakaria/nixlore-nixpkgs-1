From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12.compiler-rt: fix symlink conflict on darwin
Date: Wed, 27 Nov 2024 14:33:05 +0000
Message-ID: <320106.c2504032028@nixpkgs.nixlore.dev>
In-Reply-To: <320106@nixpkgs.nixlore.dev>
References: <320106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320106#issuecomment-2504032028
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried applying the patch on `master` (https://github.com/NixOS/nixpkgs/commit/f79630208453fd557a8c32b62a7e2c7e9fb34636) and it can no longer be applied.
Also, the build now fails with a new error: https://github.com/NixOS/nixpkgs/issues/359591.
