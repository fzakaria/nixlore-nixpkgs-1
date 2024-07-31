From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: opening links does't work for Firefox in Wayland.
Date: Wed, 31 Jul 2024 07:36:53 +0000
Message-ID: <330916.c2259867787@nixpkgs.nixlore.dev>
In-Reply-To: <330916@nixpkgs.nixlore.dev>
References: <330916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330916#issuecomment-2259867787
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might also be interesting to see if there is any log output when you try to reproduce this issue.

I had a similar issue with Firefox using Steam before, as Steam's runtime was conflicting with some dynamically loaded library of Firefox, which was evident by starting Steam in a terminal.
