From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-24.11] wlx-overlay-s: 25.3.0 -> 25.4.2"
Date: Sat, 17 May 2025 04:43:45 +0000
Message-ID: <407005.c2888073928@nixpkgs.nixlore.dev>
In-Reply-To: <407005@nixpkgs.nixlore.dev>
References: <407005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407005#issuecomment-2888073928
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not trying to blame anyone here but please consider this in order to prevent this from happening again:

Why was this backported in the first place?

If stable users can be expected to wait for the next release to get this, there was no need to backport in my eyes. The entire point of stable is to prefer stability over recency.

Also please always at least verify that backports actually build before merge. As evidenced here, you never know ;)
