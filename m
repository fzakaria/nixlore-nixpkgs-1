From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Fri, 24 Jan 2025 04:14:50 +0000
Message-ID: <374694.r2571605678@nixpkgs.nixlore.dev>
In-Reply-To: <374694@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#pullrequestreview-2571605678
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested in a virtual machine, using a RootFS built with `buildFHSEnv`, compiles and installs fine, all tests pass. Runs Bash fine, unfortunately couldn't test GUI apps as OrbStack doesn't support it. Like you said, it still builds on Apple Silicon machines if `doCheck` is set to false, and I agree that it's better to run the tests than have it compile on technically-unsupported machines :)

Reviewed-by: andre4ik3 <andre4ik3@users.noreply.github.com>
