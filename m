From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: live555
Date: Mon, 15 Jan 2024 09:19:36 +0000
Message-ID: <280885.c1891648419@nixpkgs.nixlore.dev>
In-Reply-To: <280885@nixpkgs.nixlore.dev>
References: <280885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280885#issuecomment-1891648419
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Live555 has two strange politics:
- provide no VCS, only tarballs
- remove older versions from existence

Maybe using something like an automated script to populate a git repo would help.

http://www.live555.com/liveMedia/faq.html#no-source-code-repository
