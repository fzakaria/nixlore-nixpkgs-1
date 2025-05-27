From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: add nushell-integration test
Date: Tue, 27 May 2025 12:31:50 +0000
Message-ID: <381384.c2912338108@nixpkgs.nixlore.dev>
In-Reply-To: <381384@nixpkgs.nixlore.dev>
References: <381384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381384#issuecomment-2912338108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think breaking config changes are reason enough to prevent the package from being updated.

That is not the case. The test is in passthru and could fail and won't necessarily block things.

> I would recommend to add the test to zoxide, not to nushell. zoxide has an integration for nushell, not vice versa.

I think I agree. It feels better there. We could also reference it in both packages to quickly notice a breakage.
