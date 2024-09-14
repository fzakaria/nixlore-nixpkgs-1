From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: Fix AVIF/HEIC support
Date: Sat, 14 Sep 2024 22:47:58 +0000
Message-ID: <341914.c2351203380@nixpkgs.nixlore.dev>
In-Reply-To: <341914@nixpkgs.nixlore.dev>
References: <341914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341914#issuecomment-2351203380
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we can use this PR to also enable support for HEIC files by adding `libde265` and `x265` to `buildInputs`.

Additionally, it would be great if you could rebase your PR on a recent revision of `master` to ease reviewing this locally, as this branch is currently about 60000 commits behind :eyes:
