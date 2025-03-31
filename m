From: "tennysontbardwell" <tennysontbardwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: no cairo support on `aarch64-darwin`
Date: Mon, 31 Mar 2025 19:57:01 +0000
Message-ID: <394997.c2767258411@nixpkgs.nixlore.dev>
In-Reply-To: <394997@nixpkgs.nixlore.dev>
References: <394997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394997#issuecomment-2767258411
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found one stackoverflow query which came up with a way to detect if `cairo` was skipped and print more info (and fail a test): https://stackoverflow.com/questions/44142825/cannot-install-r-with-cairo

I am not familiar enough with nix to get a shell in the appropriate build environment to debug this further (I was able to use `--keep-failing` to leave the build tree, but I did not have the appropriate environment in my shell, and I wasn't sure what build commands are executed by nix)
