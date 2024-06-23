From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dwarfs:_0.7.5_=E2=86=92_0.9.10?=
Date: Sun, 23 Jun 2024 20:22:49 +0000
Message-ID: <321996.r2134393294@nixpkgs.nixlore.dev>
In-Reply-To: <321996@nixpkgs.nixlore.dev>
References: <321996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321996#pullrequestreview-2134393294
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall looks good, a couple minor nits. Tested build and operation on x86_64-linux and aarch64-linux. Was not able to get cross to work unfortunately, probably issues with the CMake scripts. But I don't think that should hold this back.
