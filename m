From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgs, nixos)/unl0kr - update to accomodate upstream changes
Date: Sun, 08 Dec 2024 10:48:58 +0000
Message-ID: <362825.c2525586668@nixpkgs.nixlore.dev>
In-Reply-To: <362825@nixpkgs.nixlore.dev>
References: <362825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362825#issuecomment-2525586668
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco looks like unl0kr's password agent has been re-implemented in C. Should I look into it after this PR or within this PR? Both (what we have in the module and what they have on their repo) should effectively do the same thing but I'm not sure how much better is the one from upstream.

However, it's not present on any stable release but it is present on the ref specified by the buffybox package.
