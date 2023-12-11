From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: fix support for input methods
Date: Mon, 11 Dec 2023 18:09:29 +0000
Message-ID: <272972.c1850613779@nixpkgs.nixlore.dev>
In-Reply-To: <272972@nixpkgs.nixlore.dev>
References: <272972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272972#issuecomment-1850613779
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added `NIX_PROFILES` to the wrapper in this PR now.
I still think #260871 would be preferable as it also fixes this issue under Gnome + ibus and generally avoids similar issues.
