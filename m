From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.58.6 -> 0.59.0
Date: Tue, 22 Apr 2025 22:36:16 +0000
Message-ID: <396553.c2822623827@nixpkgs.nixlore.dev>
In-Reply-To: <396553@nixpkgs.nixlore.dev>
References: <396553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396553#issuecomment-2822623827
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tristan's patch unfortunately won't fix this. As he's commented above, it seems like this should need a fix is clang or its wrapper. I've already tried his patch instead of the hacky substitute locally but no luck.
