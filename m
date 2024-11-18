From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockstream-electrs: init at 0.4.1-unstable-2024-11-25
Date: Mon, 18 Nov 2024 21:38:02 +0000
Message-ID: <318195.c2484184278@nixpkgs.nixlore.dev>
In-Reply-To: <318195@nixpkgs.nixlore.dev>
References: <318195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318195#issuecomment-2484184278
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on `master` and removed the vendored `Cargo.lock` in favor of `useFetchCargoVendor`
