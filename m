From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: add ensureUsers.*.passwordFile option
Date: Fri, 12 Jul 2024 12:46:14 +0000
Message-ID: <326306.r2174643193@nixpkgs.nixlore.dev>
In-Reply-To: <326306@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306#pullrequestreview-2174643193
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't believe none of us in the thread saw the obvious need for this.

Looks great, thank you so much @Atemu 

Edit: Hm, maybe I spoke too soon, is there a full postgres restart on activation so the `postStart` has a chance to trigger? If not this could end up leading to inonsistencies with other services, making a `switch` somewhat annoying. Not a hard blocker, but it'd be better if that just worked.

Reviewed-by: TLATER <TLATER@users.noreply.github.com>
