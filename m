From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] Revert "[Backport staging-23.11] dnsmasq: 2.89 -> 2.90"
Date: Sun, 18 Feb 2024 18:14:32 +0000
Message-ID: <289790.c1951404254@nixpkgs.nixlore.dev>
In-Reply-To: <289790@nixpkgs.nixlore.dev>
References: <289790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289790#issuecomment-1951404254
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it is directly related to this upgrade, I just got a failure with 2.89 and then a success with 2.90 with this test. The exporter test does not wait for DNSMasq before testing the exporter. I made #289793 to try to fix that.
