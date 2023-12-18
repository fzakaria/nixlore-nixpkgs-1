From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: Add mingw32 support
Date: Mon, 18 Dec 2023 10:33:29 +0000
Message-ID: <274540.r1786488026@nixpkgs.nixlore.dev>
In-Reply-To: <274540@nixpkgs.nixlore.dev>
References: <274540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274540#pullrequestreview-1786488026
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't this use `lib.meta.availableOn`? iirc that's the preferred pattern.
