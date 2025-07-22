From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Tue, 22 Jul 2025 15:28:50 +0000
Message-ID: <420043.c3103388676@nixpkgs.nixlore.dev>
In-Reply-To: <420043@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#issuecomment-3103388676
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Today i went to build and run the audit testsuite (https://github.com/linux-audit/audit-testsuite), with plans of adding that to a VM test. Result: Hilariously broken, mostly because we don't even configure audit at all currently (until this PR gets a merge). This is probably not *great*, working audit (with a green test suite) would be nice.
