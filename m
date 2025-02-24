From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tectonic, tectonic-unwrapped, texpresso: fix build & clean up
Date: Mon, 24 Feb 2025 09:06:34 +0000
Message-ID: <384706.c2677797269@nixpkgs.nixlore.dev>
In-Reply-To: <384706@nixpkgs.nixlore.dev>
References: <384706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384706#issuecomment-2677797269
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I don't have this eval error locally... Probably something from master that hasn't gone into my local branch. Let me see...

**Update:**
- ~~ok I see it's c2fa08b75554ecb2c4bf7ad88e7eb4e1f591d90f. Let me see how to deal with it...~~
- ah it's not c2fa08b75554ecb2c4bf7ad88e7eb4e1f591d90f, the reason is that our overrides here breaks `texpresso`
