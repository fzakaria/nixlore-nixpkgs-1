From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `google-chrome` rendering broken on wayland, version M124 (124.0.6367.60)
Date: Mon, 22 Apr 2024 15:14:27 +0000
Message-ID: <306010.c2069837907@nixpkgs.nixlore.dev>
In-Reply-To: <306010@nixpkgs.nixlore.dev>
References: <306010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306010#issuecomment-2069837907
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply. I wasn't sure who to ping since I couldn't find a specific PR of Chrome update, then I realised Chrome inherits, [Chromium platform version](https://github.com/NixOS/nixpkgs/blob/6143fc5eeb9c4f00163267708e26191d1e918932/pkgs/applications/networking/browsers/google-chrome/default.nix#L55) and Chrome is updated along with Chromium PRs.

And the maintainer of `google-chrome` apparently is @primeos.

As a temporary workaround, I [pinned my google-chrome](https://github.com/JohnRTitor/nix-conf/commit/b8577c22302dfd1226c1e55a634a10c8ef110e6e) to https://github.com/NixOS/nixpkgs/commit/2e359fb3162c85095409071d131e08252d91a14f, which is the last revision of nixpkgs to have Chrome 123.

Please do update the Chromium package as soon as the fix lands in a release, since `google-chrome` package inherits its version from Chromium.

I'll let this issue stay open as a tracker, and for those searching for any workaround.
