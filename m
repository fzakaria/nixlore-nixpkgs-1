From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reflex: disable flaky test
Date: Tue, 08 Jul 2025 09:35:53 +0000
Message-ID: <423001.c3048120084@nixpkgs.nixlore.dev>
In-Reply-To: <423001@nixpkgs.nixlore.dev>
References: <423001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423001#issuecomment-3048120084
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite strange, and annoying, that this test is failing only in nixpkgs-review and not in a normal `nix-build`.
Are you sure, the failure doesn't occur when you are trying to build too many packages at one on the same system.

There should be no difference between `nixpkgs-review --build-args "--max-jobs 1"` and `nix-build -A python3Packages.reflex`.
