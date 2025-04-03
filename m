From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libcdio: refactor
Date: Thu, 03 Apr 2025 18:51:29 +0000
Message-ID: <393134.c2776654349@nixpkgs.nixlore.dev>
In-Reply-To: <393134@nixpkgs.nixlore.dev>
References: <393134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393134#issuecomment-2776654349
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure you want to use fetchFromGitHub? While the current release
didn’t properly mirror its tag, the GNU Savannah mirror has recent
commits & the documentation says there should also be a code @
https://git.savannah.gnu.org/cgit/libcdio.git/refs/

If the tag was there, then you could have used
https://git.savannah.gnu.org/cgit/libcdio.git/snapshot/libcdio-release-2.2.0.tar.gz
as a secondary urls mirror link which would be better for all the
times that Microsoft’s forge, GitHub, goes down.

I emailed one of the maintainers to get feedback on whether or not the
tag will be mirrored (which in hindsight I should have CCd you). If he
messages back with a confirmation, I believe we should revert that
commit & add the mirror as a fallback.
