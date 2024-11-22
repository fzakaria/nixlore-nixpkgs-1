From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php83-soap
Date: Fri, 22 Nov 2024 16:55:30 +0000
Message-ID: <358188.c2494269167@nixpkgs.nixlore.dev>
In-Reply-To: <358188@nixpkgs.nixlore.dev>
References: <358188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358188#issuecomment-2494269167
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess, the backported soap is not as new as the version on master?

No the problem also exists on master.
The php 8.3 version just doesn't have a release with the patch included.

See #358196.
