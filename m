From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Tue, 11 Feb 2025 23:02:11 +0000
Message-ID: <381224.c2652255065@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2652255065
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it also seems like it is unlikely to be synced with libguestfs very often.

I think keeping the two packages in sync won't be an issue; the only downside I see is that we're always going to be slower than the Debian folks with packaging new libguestfs versions (simply because we're effectively shipping a tiny version of Debian in the form of the appliance). I've added a comment in the `libguestfs` package explaining that the two packages need to be updated simultaneously, and in particular they can only be updated after the update lands in Debian testing.
