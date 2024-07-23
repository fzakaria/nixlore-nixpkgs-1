From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Tue, 23 Jul 2024 14:47:17 +0000
Message-ID: <328422.c2245463620@nixpkgs.nixlore.dev>
In-Reply-To: <328422@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#issuecomment-2245463620
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to fetching all the upstream patches I could, except for the `cnt_tmp` patches as those might change the behavior, instead adding `NIX_CFLAGS_COMPILE` disabling any warnings that remained errors.

Note that this should fix building with Clang on Linux too, as a consequence of fixing the Clang build for Darwin. Similarly it should now be compatible with aarch64-linux.
