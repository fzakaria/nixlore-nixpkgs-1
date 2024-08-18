From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue2 failing to find /etc/geoclue/conf.d
Date: Sun, 18 Aug 2024 23:23:03 +0000
Message-ID: <327464.c2295431743@nixpkgs.nixlore.dev>
In-Reply-To: <327464@nixpkgs.nixlore.dev>
References: <327464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327464#issuecomment-2295431743
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it has already been fixed and will probably appear in the next release.

https://gitlab.freedesktop.org/geoclue/geoclue/-/merge_requests/169

Since this issue was mostly cosmetic in the first place, I'll remove the fix from the PR.
