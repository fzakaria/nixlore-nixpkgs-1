From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "code-cursor: use chromium's inbuilt x11wayland renderer by default"
Date: Sun, 11 May 2025 17:22:37 +0000
Message-ID: <406148.c2870016743@nixpkgs.nixlore.dev>
In-Reply-To: <406148@nixpkgs.nixlore.dev>
References: <406148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406148#issuecomment-2870016743
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but @nephalemsec had a problem with it

That bug is being tracked on https://github.com/NixOS/nixpkgs/issues/404160#issuecomment-2869774377

I am not saying there isn't a problem. But the way it was "suppressed" from the Nixpkgs side was not ideal at all. 

If this is actually a bug with VSCode source, we can't fix it from our side and this should be reported to upstream instead.
