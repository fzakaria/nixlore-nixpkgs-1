From: "alexflurieagility" <alexflurieagility@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel 7 PATH issues
Date: Tue, 20 Feb 2024 15:28:06 +0000
Message-ID: <289505.c1954463630@nixpkgs.nixlore.dev>
In-Reply-To: <289505@nixpkgs.nixlore.dev>
References: <289505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289505#issuecomment-1954463630
X-GitHub-Login: alexflurieagility
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Strum355 I wonder if `use_default_shell_env` should get a trinary value like stamping that defaults to the value of `--incompatible_merge_fixed_and_default_shell_env`? It would still run the risk of breaking some random workflows, but it would have a fairly simple mitigation.
