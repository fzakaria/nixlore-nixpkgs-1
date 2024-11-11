From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 - Feature Freeze & Release Blockers
Date: Mon, 11 Nov 2024 08:28:04 +0000
Message-ID: <344920.c2467522641@nixpkgs.nixlore.dev>
In-Reply-To: <344920@nixpkgs.nixlore.dev>
References: <344920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344920#issuecomment-2467522641
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package `conan` currently builds on the `master` branch with the official binary substituter but fails some PyTest tests with the `--rebuild` flags.

Is it safe to introduce a change that would cause `conan` to rebuild during the ZHF period? (See also #354811 for the discussions.)

Update: Fixed by disabling the flaky test.
