From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.6.3 -> 5.6.4
Date: Thu, 09 Nov 2023 22:16:03 +0000
Message-ID: <264440.c1804769298@nixpkgs.nixlore.dev>
In-Reply-To: <264440@nixpkgs.nixlore.dev>
References: <264440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264440#issuecomment-1804769298
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup

```
Undefined symbols for architecture x86_64:
  "_SecTrustEvaluateWithError", referenced from:
      _ProcessPeerCerts in libwolfssl_la-internal.o
ld: symbol(s) not found for architecture x86_64
```
