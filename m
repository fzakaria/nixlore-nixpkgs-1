From: "Sixstring982" <Sixstring982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.poll: init at 0.3.1
Date: Mon, 25 Dec 2023 17:41:44 +0000
Message-ID: <276114.c1869066143@nixpkgs.nixlore.dev>
In-Reply-To: <276114@nixpkgs.nixlore.dev>
References: <276114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276114#issuecomment-1869066143
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another note, I assume this is updating riot in the end. Feel free to create a `ocamlPackages.riot: 0.0.5 -> 0.0.6` and then have three commits in the same PR, kqueue, poll and riot. This makes it faster for you to land the end product and it's a single set of changes anyway.
> 
> Thank you for your recent contributions!

Sounds good -- I'll probably follow this kind of pattern next time I need to.

I assume this works because we don't squash when merging. This makes sense!
