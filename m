From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.8-1 -> 1.0.8-4
Date: Mon, 03 Mar 2025 07:01:33 +0000
Message-ID: <385076.r2653218403@nixpkgs.nixlore.dev>
In-Reply-To: <385076@nixpkgs.nixlore.dev>
References: <385076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385076#pullrequestreview-2653218403
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using `patchSheBangs` in `postFetch`?

https://nixos.org/manual/nixpkgs/unstable/#patch-shebangs.sh
