From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Tue, 22 Sep 2026 18:30:52 +0000
Message-ID: <417836.c5781832088@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#issuecomment-5781832088
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbisi @doronbehar `python3Packages.pytestCheckHook.tests.pypck-source-module-mismatched` provided by this PR fails to build, suggesting that direct `pytest` invocation doesn't stop `pytest` from testing the CWD modules instead of the `$out` ones.
