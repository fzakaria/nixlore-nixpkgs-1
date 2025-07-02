From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parlatype: 4.2 -> 4.3
Date: Wed, 02 Jul 2025 15:27:21 +0000
Message-ID: <421710.c3028303173@nixpkgs.nixlore.dev>
In-Reply-To: <421710@nixpkgs.nixlore.dev>
References: <421710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421710#issuecomment-3028303173
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog for reference: <https://www.parlatype.xyz/2025/07/01/v4.3.html>.

This release adds support for v5 of pocketsphinx, so it’d probably be best to also enable that capability again. It was removed a [while](https://github.com/NixOS/nixpkgs/pull/170124) [ago](https://github.com/NixOS/nixpkgs/pull/195379) as part of killing the last remaining Python 2 packages, but since then v5 with Python 3 support was [added back](https://github.com/NixOS/nixpkgs/pull/334707) to the repos.

@ryantm Thank you! Can I force-push here or do I need to supersede this with my own PR?

And while I have the microphone, @gkarsay, please know that your work on Parlatype is greatly appreciated. Even though the primordial soup of small desktop apps is essentially gone compared to 20 years ago, there are still uses that nothing else covers. This one in particular I think is also genuinely novel and not really served by anything else, which is really rare at this point. So you’ve created something good here. Take the time off or pass off the project to somebody else if you need to, just don’t [think](https://www.parlatype.xyz/2025/06/12/status-update.html) that the effort was futile because you haven’t gotten it to where you imagined. It’s still great as it is.
