From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Mon, 30 Jun 2025 13:34:33 +0000
Message-ID: <420043.c3019187367@nixpkgs.nixlore.dev>
In-Reply-To: <420043@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#issuecomment-3019187367
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://github.com/linux-audit/audit-userspace/issues/469#issuecomment-3018860492>
> A new release is planned for next Monday

if this isn't merged by then, i'll bump to 4.0.6 (assuming that is the next release tag) instead of fetching the patch.

It might also make sense to test service restarting in the VM test, though i did so by adding that on my local branch and it "just worked", so chances are we are unaffected by that.
