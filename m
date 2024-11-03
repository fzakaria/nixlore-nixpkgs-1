From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backported user takeover fix breaks Guix
Date: Sun, 03 Nov 2024 19:36:13 +0000
Message-ID: <353471.c2453552150@nixpkgs.nixlore.dev>
In-Reply-To: <353471@nixpkgs.nixlore.dev>
References: <353471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353471#issuecomment-2453552150
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, Debian applied two patches, which the blog post also mentions. I would assume that’s the issue. It looks like we are missing the first of the two, https://git.savannah.gnu.org/cgit/guix.git/commit/?id=558224140dab669cabdaebabff18504a066c48d4
