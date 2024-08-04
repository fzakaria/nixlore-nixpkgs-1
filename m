From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Sun, 04 Aug 2024 03:09:01 +0000
Message-ID: <330048.r2217339858@nixpkgs.nixlore.dev>
In-Reply-To: <330048@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#pullrequestreview-2217339858
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review shows no rebuilds on `x86_64-linux` as expected.

I built `pkgsLLVM.linux` successfully on this branch (also `x86_64-linux`). I don't have an `arm` machine to double check that.

Reviewed-by: mattpolzin <mattpolzin@users.noreply.github.com>
