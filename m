From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor icu and init 74.2
Date: Wed, 21 Feb 2024 13:32:20 +0000
Message-ID: <290266.c1956659632@nixpkgs.nixlore.dev>
In-Reply-To: <290266@nixpkgs.nixlore.dev>
References: <290266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290266#issuecomment-1956659632
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, I ended up maintainer of ICU because too much stuff needs it… so I don't have strong opinions to be honest. 

Trying to switch to icu74 and pinning only what needs to be pinned sounds reasonable (also based on CVE track record and on the changelog, we don't want to stay behind and the upgrade has a chance of being smooth). That's obviously a staging-scale thing, and I am not sure how long it would take to test so much stuff…
