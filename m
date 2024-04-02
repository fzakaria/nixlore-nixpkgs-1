From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd: skip PAM related checks as they are timing out
Date: Tue, 02 Apr 2024 01:42:24 +0000
Message-ID: <298491.c2030922455@nixpkgs.nixlore.dev>
In-Reply-To: <298491@nixpkgs.nixlore.dev>
References: <298491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298491#issuecomment-2030922455
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me it was:

```
199/513 fprintd:daemon+fprintd+FPrindConcurrentPolkitRequestsTest / FPrindConcurrentPolkitRequestsTest.test_hanging_claim_does_not_block_list
```
