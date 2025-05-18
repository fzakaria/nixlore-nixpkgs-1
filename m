From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace-workspace-values.py: Update cargo.toml on only lints replace
Date: Sun, 18 May 2025 16:14:17 +0000
Message-ID: <408174.c2889076103@nixpkgs.nixlore.dev>
In-Reply-To: <408174@nixpkgs.nixlore.dev>
References: <408174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408174#issuecomment-2889076103
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this looks good. (Realized I was requesting review from the wrong person for this, sorry @K900.)

Could you add a test for this scenario? See `pkgs/build-support/rust/import-cargo-lock/tests`. Might be enough to just modify an existing test to exhibit this case, not 100% sure off the top of my head.

(You can rebase your local branch (or a copy of it) on master for easier testing. :))
