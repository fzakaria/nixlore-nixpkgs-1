From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Tue, 19 Dec 2023 20:57:47 +0000
Message-ID: <275384.c1863462134@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1863462134
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An AppStream PR was [merged](https://github.com/NixOS/nixpkgs/pull/272049) by @bobby285271 about 2 weeks ago.
I can't say for sure, but given the delay between merge and it popping up in unstable, perhaps that backport is related?

EDIT:
Similar story for [this PR regarding zenity](https://github.com/NixOS/nixpkgs/pull/262176) which was merged by @lucasew.
