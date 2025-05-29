From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/terminfo:_ignore_packages_with_incompatib?= =?utf-8?q?le_platforms_in_all-te=E2=80=A6?=
Date: Thu, 29 May 2025 04:15:57 +0000
Message-ID: <411317.c2918248579@nixpkgs.nixlore.dev>
In-Reply-To: <411317@nixpkgs.nixlore.dev>
References: <411317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411317#issuecomment-2918248579
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am evaluating the test, because I want to know, if it fails.

I don't want either of them, I want the test to pass, because I made the test and have responsibility as the maintainer.

The test part that fails is collecting all available derivations with `terminfo` in `outputs` and verifying they are installed, when you enable `enableAllTerminfo`. It fails because it does not consider `platforms` as a part of availability.
