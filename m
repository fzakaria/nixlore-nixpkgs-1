From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.11] expat: 2.5.0 -> 2.6.2
Date: Tue, 26 Mar 2024 21:25:14 +0000
Message-ID: <295859.c2021500588@nixpkgs.nixlore.dev>
In-Reply-To: <295859@nixpkgs.nixlore.dev>
References: <295859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295859#issuecomment-2021500588
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created #299306 to backport the patch for CVE-2024-28757.

The Ubuntu team has backport the fix for CVE-2023-52425 (see https://git.launchpad.net/ubuntu/+source/expat/commit/?id=2ec8b79e7283ce97b32bd722ef9799e9444b4ff5), I tried to apply the patch but it breaks the tests (test_return_ns_triplet, test_column_number_after_parse and test_default_current).
