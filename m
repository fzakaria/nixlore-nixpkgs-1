From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] vmware-workstation: 17.0.2 -> 17.5.1
Date: Thu, 14 Mar 2024 22:18:31 +0000
Message-ID: <294302.r1937813427@nixpkgs.nixlore.dev>
In-Reply-To: <294302@nixpkgs.nixlore.dev>
References: <294302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294302#pullrequestreview-1937813427
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This includes the fixes for CVE-2024-22252, CVE-2024-22253, CVE-2024-22255.

https://www.vmware.com/security/advisories/VMSA-2024-0006.html

While the drop of the virtual printer feature can be considered a breaking change
it is an unfree package so our posibilities are limited. Shipping fixes for a possible
VM escape is probably more valuable.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
