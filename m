From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add stack clash protection hardening flag
Date: Wed, 14 Feb 2024 14:53:07 +0000
Message-ID: <288748.c1943971655@nixpkgs.nixlore.dev>
In-Reply-To: <288748@nixpkgs.nixlore.dev>
References: <288748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288748#issuecomment-1943971655
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the coreutils tests fail with:
```
test-getdtablesize.c:37: assertion 'dup2 (0, getdtablesize() - 1) == getdtablesize () - 1' failed
```
