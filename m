From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 07 Dec 2023 04:07:30 +0000
Message-ID: <264331.c1844269320@nixpkgs.nixlore.dev>
In-Reply-To: <264331@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#issuecomment-1844269320
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a [new module](https://github.com/NixOS/nixpkgs/blob/6f003bb398f077d886900100d24fc751cf9e9cbe/CONTRIBUTING.md#changes-acceptable-for-releases) (and some new options for the Guix package that appear to match the previous baked-in values), could this be backported to 23.11? I recently started using your overlay repo (thanks!) and just noticed this PR that barely missed the release (and https://github.com/NixOS/nixpkgs/pull/246975 did make it). I was planning to switch to stable NixOS now that I can try moving my home environment to Guix.
