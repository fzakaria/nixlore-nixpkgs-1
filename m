From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isd: init at 0.2.0
Date: Sun, 26 Jan 2025 11:38:53 +0000
Message-ID: <376933.r2574208117@nixpkgs.nixlore.dev>
In-Reply-To: <376933@nixpkgs.nixlore.dev>
References: <376933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376933#pullrequestreview-2574208117
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nicely done, thanks!

Tested most of the functionality of the binary and the code looks good. You could also add `meta.changelog`.

Python tree-sitter has been failing for almost 2 months on aarch64-linux: https://hydra.nixos.org/build/285708581, https://github.com/NixOS/nixpkgs/issues/372375

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
