From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 03 Apr 2025 16:47:51 +0000
Message-ID: <385143.c2776395495@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2776395495
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, AFAICT this is ready to land. I just synced my locally-overridden module with this one, and adjusted the failure mode I had discovered after a while. I also wrote the pending release notes.

As future work I'll maybe add the `containers.<name>.autoDesync` option, but I won't be doing that as part of this PR just yet, to avoid landing too much at once.

AFAICT all negative comments have been handled, with the documentation now very explicit on the potential issues that could arise, and only recommending known-good setups. The only remaining question is the naming of the option, that [seems to have no clear winner](https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2726010299).

I also upped the PR in the matrix communities a few times with no new comments, so if I don't hear someone yelling at me within like a week, I'll probably land this :smile:
