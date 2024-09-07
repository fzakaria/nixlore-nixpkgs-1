From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Move package definition into by-name directory
Date: Sat, 07 Sep 2024 00:15:16 +0000
Message-ID: <338675.c2334959666@nixpkgs.nixlore.dev>
In-Reply-To: <338675@nixpkgs.nixlore.dev>
References: <338675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338675#issuecomment-2334959666
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concur with @mweinelt.

I too dislike moving stuff to by-name (or do nixfmt) just for the sake of it but, in this case, the ultimate intention is to unlock usage of the merge bot; it's almost like an opt-in.
