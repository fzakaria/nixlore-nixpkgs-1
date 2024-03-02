From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: brave (from source & for aarch64)
Date: Sat, 02 Mar 2024 00:39:57 +0000
Message-ID: <292650.c1974136402@nixpkgs.nixlore.dev>
In-Reply-To: <292650@nixpkgs.nixlore.dev>
References: <292650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292650#issuecomment-1974136402
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this is a duplicate of
- #278278 and
- #258153

> Not sure whether or not I should ping the current `brave` package maintainers, as packaging for a precompiled binary is very different from packaging from source.

I would argue `brave` is their package and they should be at least made away of this issue/request here.
As such: cc @uskudnik @rht @JeffLabonte @nasirhm @buckley310

> In addition, `aarch64` support has been updated upstream, but the `.deb`-based NixOS package is still only for `x86-64_linux`. (Although there are probably `aarch64`-compatible deb files to pull, so a `.deb`-based package is still capable of addressing that issue.)

Yes, there seems to be `brave-browser_1.63.162_arm64.deb` in <https://github.com/brave/brave-browser/releases/tag/v1.63.162>.
Should be fairly simple to add that precompiled binary to `brave`s current nixpkgs derivation.

> Possibly relevant to @networkException and @emilylange, as they're involved in maintaining the Chromium src-based package -- though I understand that significant changes have occurred upstream in the Brave fork.

We (@networkException and I) don't have time for this, sorry.
