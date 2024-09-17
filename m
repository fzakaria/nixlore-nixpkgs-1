From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: 0.4.0 -> 0.5.1
Date: Tue, 17 Sep 2024 14:02:26 +0000
Message-ID: <342392.r2309865225@nixpkgs.nixlore.dev>
In-Reply-To: <342392@nixpkgs.nixlore.dev>
References: <342392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342392#pullrequestreview-2309865225
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm going to approve this with the caveat that this only works with the `fuzzel` available in unstable (`1.11.0`+), since it requires the 2 new command line options: `--no-sort` and `--counter`: 
- fuzzel changelog: https://codeberg.org/dnkl/fuzzel/releases/tag/1.11.0
- raffi change: https://github.com/chmouel/raffi/commit/9a30d6b47f47a0418bfbe286dff394e7bb8a5d71

Reviewed-by: aos <aos@users.noreply.github.com>
