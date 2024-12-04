From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpvacious: 0.36 -> 0.37
Date: Wed, 04 Dec 2024 17:07:55 +0000
Message-ID: <360907.c2518048380@nixpkgs.nixlore.dev>
In-Reply-To: <360907@nixpkgs.nixlore.dev>
References: <360907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360907#issuecomment-2518048380
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream contains a change which relies on [`setsid(1)`] (from `util-linux`) when used with goldendict (a non-default configuration) to send the goldendict process into the background.

goldendict doesn't seem to be supported by the package as-is, so there's no concern about impacting support of non-Linux platforms.

[`setsid(1)`]: https://www.man7.org/linux/man-pages/man1/setsid.1.html
