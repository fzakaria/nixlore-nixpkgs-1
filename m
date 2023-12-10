From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny: 3.1.0 -> 3.2.0
Date: Sun, 10 Dec 2023 03:07:54 +0000
Message-ID: <267754.c1848843184@nixpkgs.nixlore.dev>
In-Reply-To: <267754@nixpkgs.nixlore.dev>
References: <267754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267754#issuecomment-1848843184
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems RAM is the deciding factor in triggering https://github.com/NixOS/nixpkgs/pull/267754#issuecomment-1814829936.
I tried adding `env.NODE_OPTIONS = "--max_old_space_size=4096";` to the derivation but it doesn't help.

When i move the build to a remote with more RAM and it seems to succeed.
