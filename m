From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-live-desktop: 2.73.1 -> 2.75.0
Date: Thu, 25 Jan 2024 07:05:06 +0000
Message-ID: <283684.r1842966916@nixpkgs.nixlore.dev>
In-Reply-To: <283684@nixpkgs.nixlore.dev>
References: <283684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283684#pullrequestreview-1842966916
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add
```
sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
to `meta`.
