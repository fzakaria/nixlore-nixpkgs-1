From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skawarePackages: add manpages to their respective packages
Date: Mon, 04 Mar 2024 21:02:11 +0000
Message-ID: <293124.c1977449223@nixpkgs.nixlore.dev>
In-Reply-To: <293124@nixpkgs.nixlore.dev>
References: <293124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293124#issuecomment-1977449223
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Symlinking ran into weird effects during fixup phase, so I didn’t want to spend more time than necessary; hardlinking should work its magic.
