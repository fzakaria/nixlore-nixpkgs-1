From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsignal-ffi: 0.36.1 -> 0.39.2, mautrix-signal: unstable-2023-12-30 -> unstable-2024-01-30
Date: Sat, 03 Feb 2024 15:04:15 +0000
Message-ID: <285374.c1925352122@nixpkgs.nixlore.dev>
In-Reply-To: <285374@nixpkgs.nixlore.dev>
References: <285374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285374#issuecomment-1925352122
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installed it some days ago using the module from #277368. After that relaying was broken and I had to trigger a login to signal again (connect the matrix bot to the phone app). I guess this has do be done for some updates and is not unusual.

Everything seems to work (did minor testing for a minute only). I'm running it on a virtual aarch64 server.

With the previous version I had issues forwarding images with text from matrix to signal (text was not forwarded). This seems to be fixed in this version.

Thanks for the update pr @Ma27!
