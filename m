From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: disable memlocking when building with PAM support
Date: Wed, 28 May 2025 07:15:42 +0000
Message-ID: <411653.c2915236124@nixpkgs.nixlore.dev>
In-Reply-To: <411653@nixpkgs.nixlore.dev>
References: <411653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411653#issuecomment-2915236124
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am good with master, as I have seen it go both ways. Maybe we should just prefer master for openssh from now-on, the rebuild counts are fairly low compared to other rebuild-the-world mass rebuilds that end up in staging.

However: I will let @philiptaron chime in as we recently had another like this.
