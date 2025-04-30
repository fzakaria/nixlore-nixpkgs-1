From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: fix update script
Date: Wed, 30 Apr 2025 14:08:04 +0000
Message-ID: <403032.c2842112273@nixpkgs.nixlore.dev>
In-Reply-To: <403032@nixpkgs.nixlore.dev>
References: <403032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403032#issuecomment-2842112273
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we can stick to the docs, we should. Just for consistency's sake. But that's just personal preference.

I can refactor code to do less changes. Like, avoid `WORKDIR`. Is that what you want?

Or is it to use `nix-prefetch-url` over `nurl`?
