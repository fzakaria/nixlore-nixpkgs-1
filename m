From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Thu, 02 Oct 2025 14:05:07 +0000
Message-ID: <402179.c3361374671@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3361374671
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@no-ej Right now, there is https://github.com/NixOS/nixpkgs/pull/447979, which will backport `curl-impersonate-chrome` to `release-25.05`, and it will end up in stable in roughly 3-4 days (probably by Sunday or Monday if merged today). You can track the progress here: https://nixpk.gs/pr-tracker.html?pr=447979

> Is there hope for when the next stable 25.11 will be out?

It's been in 25.11 for a while (ever since https://github.com/NixOS/nixpkgs/pull/434011 got merged), 25.11 is basically unstable
