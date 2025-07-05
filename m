From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run Musescore 4 appimage (appimage-run & nix-ld): Could not load the Qt platform plugin "xcb"
Date: Sat, 05 Jul 2025 18:51:27 +0000
Message-ID: <294052.c3039684640@nixpkgs.nixlore.dev>
In-Reply-To: <294052@nixpkgs.nixlore.dev>
References: <294052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294052#issuecomment-3039684640
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora this issue is old and I'm pretty sure it'd require testing again with the latest release of musescore. Since Nixpkgs distributes Musescore built natively - without an appimage, I'm not sure we have the spoons to help with this bug report. Hence I'll think I'll close this. If you still experience issues with the `musescore` package of Nixpkgs - not the appimage, please open a new issue.

See also https://github.com/NixOS/nixpkgs/issues/345632 .
