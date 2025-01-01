From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmonad: make sure new config is used after nixos-rebuild switch
Date: Wed, 01 Jan 2025 17:26:20 +0000
Message-ID: <369853.c2567086344@nixpkgs.nixlore.dev>
In-Reply-To: <369853@nixpkgs.nixlore.dev>
References: <369853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369853#issuecomment-2567086344
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp I have updated the comment.  It should be more clear now.

> I have noticed that often my keyboard doesn't work when I switch config after modifying the kmonad config, so presumably this addresses that?

If by "does't work", you mean the old config is still used, then yes, this PR addresses that.

> Are path units treated specially by s-t-c?

Yes, path units are ignored by s-t-c.  But it is orthogonal to the issue here.
