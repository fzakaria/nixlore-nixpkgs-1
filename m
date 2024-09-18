From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] signal-desktop: 7.22.0 -> 7.24.1, signal-desktop-beta: 7.23.0-beta.1 -> 7.25.0-beta.2, signal-desktop(aarch64): 7.19.0 -> 7.23.0
Date: Wed, 18 Sep 2024 14:16:33 +0000
Message-ID: <342687.c2358603174@nixpkgs.nixlore.dev>
In-Reply-To: <342687@nixpkgs.nixlore.dev>
References: <342687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342687#issuecomment-2358603174
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @teutat3s Test failure just looks flaky to me, but pinging for a second opinion.

Yeah, that test has been flaky since 23.11, somehow only for backports. It passes locally.
