From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vmware-workstation: 17.5.2 -> 17.6.1
Date: Tue, 15 Oct 2024 19:52:04 +0000
Message-ID: <343028.c2414879308@nixpkgs.nixlore.dev>
In-Reply-To: <343028@nixpkgs.nixlore.dev>
References: <343028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343028#issuecomment-2414879308
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making me double-check this, @js6pak. No, indeed, it wasn't starting!

I've applied the patch and I'm honestly a bit astounded that you managed to make VMware use skip the bundled libraries.
I've tried this in the past (with earlier versions, obviously) and didn't manage to get it working.

Getting rid of some more of the shipped libraries also seems worthwhile. I had a commit that removed a bunch of stuff, but unfortunately it is lost in time/force-push crimes.
