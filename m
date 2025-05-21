From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golly: fix build on darwin
Date: Wed, 21 May 2025 22:01:57 +0000
Message-ID: <409514.c2899354100@nixpkgs.nixlore.dev>
In-Reply-To: <409514@nixpkgs.nixlore.dev>
References: <409514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409514#issuecomment-2899354100
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not deterministic, even without parallel building.
```
error: derivation '/nix/store/j2m0chbvqi8ahisjkh3z2s0aashk9z9h-golly-4.3.drv' may not be deterministic: output '/nix/store/vj20r03c7d12lpgwssj5qghnicaaf2h9-golly-4.3' differs from '/nix/store/vj20r03c7d12lpgwssj5qghnicaaf2h9-golly-4.3.check'
```
