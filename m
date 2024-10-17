From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man: System manpages have higher priority than user manpages
Date: Thu, 17 Oct 2024 11:34:41 +0000
Message-ID: <348946.c2419282042@nixpkgs.nixlore.dev>
In-Reply-To: <348946@nixpkgs.nixlore.dev>
References: <348946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348946#issuecomment-2419282042
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @matthewbauer 

I think variants of this issue can't really be solved with how `man-db` works. Maybe we should move more of the configuration into the `man-db` nixos module, so it's easier for users to work around such problems.
