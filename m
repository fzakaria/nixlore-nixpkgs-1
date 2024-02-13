From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311.pkgs.grip
Date: Tue, 13 Feb 2024 10:56:54 +0000
Message-ID: <288478.c1941197150@nixpkgs.nixlore.dev>
In-Reply-To: <288478@nixpkgs.nixlore.dev>
References: <288478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288478#issuecomment-1941197150
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this has already been fixed upstream in https://github.com/joeyespo/grip/commit/2784eb2c1515f1cdb1554d049d48b3bff0f42085. There isn't a tagged release containing this fix though (it seems like there _was_ a 4.6.2 but it's gone now: https://github.com/joeyespo/grip/issues/380), so maybe it just needs pulling in as a patch?
