From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.4.1 -> 2025.4.11
Date: Wed, 23 Apr 2025 16:05:16 +0000
Message-ID: <400397.c2824809009@nixpkgs.nixlore.dev>
In-Reply-To: <400397@nixpkgs.nixlore.dev>
References: <400397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400397#issuecomment-2824809009
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding ?
```nix
__darwinAllowLocalNetworking = true;
```
