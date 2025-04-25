From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] openssh: fix CVE-2025-32728 in 9.x
Date: Fri, 25 Apr 2025 00:50:54 +0000
Message-ID: <401506.c2829144565@nixpkgs.nixlore.dev>
In-Reply-To: <401506@nixpkgs.nixlore.dev>
References: <401506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401506#issuecomment-2829144565
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified nixosTests.openssh on x86_64 and aarch64. Also verified that tests in #401589 fail before cherry-picking this patch, and succeed afterwards. Merging.
