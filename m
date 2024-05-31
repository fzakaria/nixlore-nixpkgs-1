From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] mastodon: 4.2.8 -> 4.2.9
Date: Fri, 31 May 2024 10:03:15 +0000
Message-ID: <315952.c2141684345@nixpkgs.nixlore.dev>
In-Reply-To: <315952@nixpkgs.nixlore.dev>
References: <315952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315952#issuecomment-2141684345
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Damn, I'm sorry

No worries, it happens!

---

A few thoughts (though I'm on the consuming side on pkgs.mastodon, so not sure if that makes sense):

For 24.05: as you said, it's not the "official" way to use the module and the release itself is in beta. IMHO it's sufficient to add a note to the release notes.

For 23.11 I see a few options:
* apply the security patches by hand (we surely have people upgraded to 4.2.9 now, though).
* try to find a condition where to warn/assert, maybe?
