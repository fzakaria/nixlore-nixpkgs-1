From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages: llvmPackages_19 -> llvmPackages_21
Date: Mon, 06 Oct 2025 08:36:30 +0000
Message-ID: <407738.c3370501690@nixpkgs.nixlore.dev>
In-Reply-To: <407738@nixpkgs.nixlore.dev>
References: <407738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407738#issuecomment-3370501690
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `llvmPackages` is at `21` in `master` it also broke `cvise`. Proposed a workaround as:
- https://github.com/NixOS/nixpkgs/pull/445714
