From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: patch to fix unlocking encrypted fs at boot with bcachefs-tools-1.7.0
Date: Sat, 18 May 2024 03:59:30 +0000
Message-ID: <310504.c2118627460@nixpkgs.nixlore.dev>
In-Reply-To: <310504@nixpkgs.nixlore.dev>
References: <310504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310504#issuecomment-2118627460
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor I think I just hit the same breakage on upgrading myself...

But unless I'm mistaken bcachefs-tools builds off a tag where this patch _does_ work, and that hasn't changed?  And I upgraded from 6.9-rc6 to 6.9.1 which shouldn't have changed interactions here significantly?  (In short - I'm confused.  If I have time this weekend I'll see what happens if I revert my system's kernel to see if that helps...)
