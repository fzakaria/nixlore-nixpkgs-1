From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.8.9 -> 3.8.10
Date: Thu, 10 Jul 2025 16:26:56 +0000
Message-ID: <424095.c3058134435@nixpkgs.nixlore.dev>
In-Reply-To: <424095@nixpkgs.nixlore.dev>
References: <424095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424095#issuecomment-3058134435
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unresolved so far:
```
FAIL: system-override-compress-cert
===================================

./compress-cert-conf expected to succeed
FAIL system-override-compress-cert.sh (exit status: 1)
```
https://gitlab.com/gnutls/gnutls/-/issues/1721
