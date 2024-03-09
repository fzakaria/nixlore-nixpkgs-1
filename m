From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32-bit Source games do not launch properly
Date: Sat, 09 Mar 2024 19:58:55 +0000
Message-ID: <271483.c1986962584@nixpkgs.nixlore.dev>
In-Reply-To: <271483@nixpkgs.nixlore.dev>
References: <271483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271483#issuecomment-1986962584
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[As it turns out, there’s commits in GCC’s 14.x, 13.x and 12.x branches that prevent outdated versions of tcmalloc from causing this issue.](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=113258#c24) Those commits are from 2024, but the [most](https://gcc.gnu.org/gcc-13/) [recent](https://gcc.gnu.org/gcc-12/) [releases](https://gcc.gnu.org/gcc-11/) of GCC are all from 2023, so the fix isn’t in any stable release of GCC yet. Perhaps we could patch GCC in the meantime?
