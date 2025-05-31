From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: PRIME offloading: Explain how to run Xorg on Intel
Date: Sat, 31 May 2025 21:10:08 +0000
Message-ID: <412648.c2925734303@nixpkgs.nixlore.dev>
In-Reply-To: <412648@nixpkgs.nixlore.dev>
References: <412648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412648#issuecomment-2925734303
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current "solution" of adding modesetting to videoDrivers is adding three sections to the xorg.conf which shouldn't/isn't needed

@Gerg-L Not sure I understand. How does the proposed change (adding `"modesetting"` to `videoDrivers`) change/reduce the number of sections added to `xorg.conf`?

Did you see my added code comment

https://github.com/NixOS/nixpkgs/pull/412648/files#diff-28ea4da3a9a595f8bd1a37a555c229f998f3a11b0715ebc5842ba266384eba73R476

or is it wrong?
