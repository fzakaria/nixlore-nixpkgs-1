From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: fix: make patched bash a native binary
Date: Mon, 20 Nov 2023 02:11:42 +0000
Message-ID: <268614.c1818102605@nixpkgs.nixlore.dev>
In-Reply-To: <268614@nixpkgs.nixlore.dev>
References: <268614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268614#issuecomment-1818102605
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For other issues on recent main branch seems like recent switch to CLang 16 is to blame, have a draft https://github.com/NixOS/nixpkgs/pull/268620 but it needs more work, turns out we can't override `-Werror` in `upb` dependency in 1-liner with common cflags
