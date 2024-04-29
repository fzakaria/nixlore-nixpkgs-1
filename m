From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-tss: 4.0.1 -> 4.1.0
Date: Mon, 29 Apr 2024 16:40:27 +0000
Message-ID: <307100.c2083192088@nixpkgs.nixlore.dev>
In-Reply-To: <307100@nixpkgs.nixlore.dev>
References: <307100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307100#issuecomment-2083192088
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes the fix for CVE-2024-29040 (not yet disclosed?).

Would it make sense to first upgrade to 4.0.2 as it only seems to contain fixes and then work on the upgrade to 4.1.0 which does not seem to smooth?
We will probably need 4.0.2 for the 23.11 branch anyway.
