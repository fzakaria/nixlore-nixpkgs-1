From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.14 -> 6.15
Date: Tue, 27 May 2025 21:19:27 +0000
Message-ID: <411295.c2914081890@nixpkgs.nixlore.dev>
In-Reply-To: <411295@nixpkgs.nixlore.dev>
References: <411295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411295#issuecomment-2914081890
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Addendum: Might be considerable to target `staging` due to many rebuilds.

Previous bumps went into `master`. It looks like the main rebuild source is `sbcl` packages. I can redirect to `staging` if it's still a concern.
