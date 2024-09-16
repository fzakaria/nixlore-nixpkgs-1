From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Mon, 16 Sep 2024 09:00:44 +0000
Message-ID: <318210.c2352359055@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2352359055
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have already made a fix and will make a PR out of it very soon. MuseScore's argv0 will always end with `/mscore` regardless of the way it is launched, so `.desktop` can stay the same. (In my experience during system upgrades .desktop files are more convenient without absolute paths.)
