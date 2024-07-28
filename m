From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix -Bprefix to not confuse lib/libc++.so and bin/c++
Date: Sun, 28 Jul 2024 20:40:25 +0000
Message-ID: <317224.r2203570302@nixpkgs.nixlore.dev>
In-Reply-To: <317224@nixpkgs.nixlore.dev>
References: <317224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317224#pullrequestreview-2203570302
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. I successfully bootstrapped and built haskellPackages.fmt on aarch64-darwin, x86_64-darwin, and x86_64-linux.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
