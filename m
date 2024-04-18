From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: document upkeep process
Date: Thu, 18 Apr 2024 12:35:51 +0000
Message-ID: <298479.c2063764595@nixpkgs.nixlore.dev>
In-Reply-To: <298479@nixpkgs.nixlore.dev>
References: <298479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298479#issuecomment-2063764595
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's becoming a bit complex to understand for me, I guess It'll be easier on the PR.

However, to put it simple, **unstable and stable should share at least one minor k3s version**.

I a gree with this sentence: 

> To avoid coupling system upgrade and K3s upgrade, it would be necessary to keep last stable version in unstable

Reasoning:

- A system upgrade is hard enough.
- If something breaks, it'll be easier to know if it's k3s itself or the rest of your NixOS.
