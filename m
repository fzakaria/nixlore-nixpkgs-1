From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-unwrapped: 121.0.1 -> 122.0
Date: Sun, 04 Feb 2024 11:05:19 +0000
Message-ID: <283010.c1925703583@nixpkgs.nixlore.dev>
In-Reply-To: <283010@nixpkgs.nixlore.dev>
References: <283010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283010#issuecomment-1925703583
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says commit 3b64fdbae9648eae53a15499d3df3c250a83e84f `firefox-unwrapped: 121.0.1 -> 122.0` broke the camera handling on `https://meet.google.com` for me.

Fedora saw the same: https://discussion.fedoraproject.org/t/firefox-122-workaround-to-fix-google-meet-issue/103667

The claim is that `--with-system-libvpx` causes the problem.
