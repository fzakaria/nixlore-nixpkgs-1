From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages{12-git}.clang: don't swallow unsupported option errors when compiling + linking
Date: Sun, 17 Nov 2024 15:24:36 +0000
Message-ID: <356547.r2441056352@nixpkgs.nixlore.dev>
In-Reply-To: <356547@nixpkgs.nixlore.dev>
References: <356547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356547#pullrequestreview-2441056352
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The patch seems reasonable and it seems like the most elegant fix for the OCaml problem. We can revert if upstream has opinions on it later.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
