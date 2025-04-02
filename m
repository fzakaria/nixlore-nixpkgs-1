From: "ymstnt" <ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_beeper_3.110.1_=E2=86=92_4.0.623?=
Date: Wed, 02 Apr 2025 21:41:32 +0000
Message-ID: <389967.c2773802659@nixpkgs.nixlore.dev>
In-Reply-To: <389967@nixpkgs.nixlore.dev>
References: <389967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389967#issuecomment-2773802659
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the tips! I had tried switching the pname to "beepertexts" but maybe that was causing the problem. So the bin file is "beeper" as well, and only the .desktop file is name "beepertexts" ?

Yes, that would be correct. My guess is that since the [Automattic acquisition](https://blog.beeper.com/2024/04/09/beeper-is-joining-automattic/)  Beeper has started making the new desktop app using code from [Texts.com](https://texts.com/), thus the name "beepertexts". However, it is probably just an internal name for this new desktop app, probably so they could differentiate the legacy Beeper app forked from Element from this one, that's why the binary stayed "beeper", I guess.

That being said, the legacy apps seem to be gone from their [download page](https://www.beeper.com/download). I wonder if this is because they're now considered stable, which is weird, since there was a blog post in February announcing the "beta version of the next-generation of desktop apps".
In any case, I didn't bother touching the updater-script part, so don't copy that from my package, they're still pointing to the legacy client.

Everything else seems to be working correctly, I've been using the new client this way since a few months without any problems whatsoever.
