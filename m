From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnBerryDeps: "bad certificate format" error on macOS
Date: Tue, 17 Jun 2025 15:31:59 +0000
Message-ID: <415328.c2980845522@nixpkgs.nixlore.dev>
In-Reply-To: <415328@nixpkgs.nixlore.dev>
References: <415328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415328#issuecomment-2980845522
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is caused by the sandbox being enabled, causing it to not be able to read the cert file outside of the sandbox.

This should be solved after #401942 hits the non-staging branches.

PR tracker: https://nixpk.gs/pr-tracker.html?pr=401942 
25.05 backport PR's tracker too: https://nixpk.gs/pr-tracker.html?pr=409945
