From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labelbox: 6.6.0 -> 6.10.0
Date: Tue, 20 May 2025 12:10:43 +0000
Message-ID: <407797.r2853913282@nixpkgs.nixlore.dev>
In-Reply-To: <407797@nixpkgs.nixlore.dev>
References: <407797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407797#pullrequestreview-2853913282
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you enable networking for sandboxing darwin by adding:

```
__darwinAllowLocalNetworking = true;
```

Not a blocker as sandbox is relaxed by default on darwin
