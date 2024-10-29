From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coder
Date: Tue, 29 Oct 2024 14:13:20 +0000
Message-ID: <266037.c2444393182@nixpkgs.nixlore.dev>
In-Reply-To: <266037@nixpkgs.nixlore.dev>
References: <266037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266037#issuecomment-2444393182
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coder now builds successfully on both `aarch64-darwin` and `x86_64-darwin` on the current `master`. Hydra doesn't build it because it depends on `terraform`, which has an unfree license and Hydra doesn't build unfree packages.
