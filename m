From: "callyral" <callyral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita: No LADSPA plugins were found!
Date: Wed, 03 Jul 2024 00:38:41 +0000
Message-ID: <306410.c2204785109@nixpkgs.nixlore.dev>
In-Reply-To: <306410@nixpkgs.nixlore.dev>
References: <306410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306410#issuecomment-2204785109
X-GitHub-Login: callyral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Audio is now working after Krita 5.2.3 update (unstable) today, at least with mp3 files as I haven't tested wav yet.

I think #323481 probably fixed it. If it stops working again, then this issue should probably be reopened. I realised Krita updated in the repos and immediately went to test audio on it, I wasn't expecting it to work.
