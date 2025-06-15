From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 24.5.0 -> 25.6.0
Date: Sun, 15 Jun 2025 07:30:04 +0000
Message-ID: <415020.c2973560398@nixpkgs.nixlore.dev>
In-Reply-To: <415020@nixpkgs.nixlore.dev>
References: <415020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415020#issuecomment-2973560398
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @afh ,  thanks for checking.  You're right, the hashes mismatch, now also for me.

It strongly seems upstream replaced [their release tag](https://github.com/smplayer-dev/smplayer/releases/tag/v25.6.0)  with a new one pointing to a new version:

*   "Jun 8, 2025, 3:15 PM GMT+2": @r-ryantm creates the pull request at hand.
*   "Jun 9, 2025, 11:15 AM GMT+2": I [post my review](https://github.com/NixOS/nixpkgs/pull/415020#pullrequestreview-2909455333), after testing with the release tag of that point in time.
*   "Jun 9, 2025, 1:30 PM GMT+2": upstream [creates the current release tag](https://github.com/smplayer-dev/smplayer/releases/tag/v25.6.0), as can be verified by the `<relative-time>` HTML element in the github page there (as of this writing).

I couldn't find anything in upstream Issues or Pull Requests that might document the release tag replacement.

*sigh*

I [created a pull request to update the hash](https://github.com/NixOS/nixpkgs/pull/416891).  Let's hope this doesn't happen to often.
