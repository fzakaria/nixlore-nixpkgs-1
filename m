From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-chrome: rm google-chrome.desktop
Date: Sun, 18 May 2025 16:55:23 +0000
Message-ID: <408304.r2849042693@nixpkgs.nixlore.dev>
In-Reply-To: <408304@nixpkgs.nixlore.dev>
References: <408304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408304#pullrequestreview-2849042693
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like `NoDisplay = true` is supposed to hide this desktop menu entry from the app launchers.[^1] Even though that doesn't seem to work for some reason.[^2]

As long as that is there, it's safe to assume that Chrome devs are not looking to make this the default, for now, at least. If they completely deprecate `google-chrome.desktop`, we will follow suit and remove it from this package.

Thanks for the inputs and PR @Prince213, blocking this PR for now.

[^1]: https://wiki.archlinux.org/title/Desktop_entries
[^2]: https://github.com/NixOS/nixpkgs/pull/407964#discussion_r2094168810
