From: "andreaswolf" <andreaswolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: 1.23.3 -> 1.23.4
Date: Fri, 09 Aug 2024 11:12:54 +0000
Message-ID: <332728.c2277714663@nixpkgs.nixlore.dev>
In-Reply-To: <332728@nixpkgs.nixlore.dev>
References: <332728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332728#issuecomment-2277714663
X-GitHub-Login: andreaswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this should be backported to 24.05 as well, since the version in there (1.23.1) uses a web image where at least the nginx PGP key has expired in June. Thus the image is broken once you try installing additional packages (which is a pretty frequent use case in my experience).
