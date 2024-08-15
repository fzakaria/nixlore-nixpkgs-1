From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: fix tests
Date: Thu, 15 Aug 2024 14:50:51 +0000
Message-ID: <334858.c2291438996@nixpkgs.nixlore.dev>
In-Reply-To: <334858@nixpkgs.nixlore.dev>
References: <334858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334858#issuecomment-2291438996
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's better to store patch file in nixpkgs in case upstream gets rebased/diaappears after merging but other than that, LGTM

I think this is fine, as fetchpatch is used nearly 3000 times in nixpkgs, including elsewhere in this file. But I'm happy to change it if others think it needs changing.
