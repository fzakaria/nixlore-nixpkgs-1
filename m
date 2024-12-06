From: "OscarCunningham" <OscarCunningham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Birdtray hard codes a default path
Date: Fri, 06 Dec 2024 11:37:48 +0000
Message-ID: <291745.c2522983668@nixpkgs.nixlore.dev>
In-Reply-To: <291745@nixpkgs.nixlore.dev>
References: <291745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291745#issuecomment-2522983668
X-GitHub-Login: OscarCunningham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ddogfoodd I just got birdtray working on NixOS myself. I had the issue in this thread, which I fixed by changing `/usr/bin/thunderbird` to `/run/current-system/sw/bin/thunderbird` in my birdtray settings. But I also had this issue https://github.com/gyunaev/birdtray/issues/426 with an incompatibility between birdtray and wayland. I started birdtray with the `WAYLAND_DISPLAY` environment variable disabled, and it worked perfectly.

The reason I mention this is that it sounds like the fix above might actually have worked, but it still seems buggy to you because you're also experiencing the wayland bug.

Also tagging @eclairevoyant .
