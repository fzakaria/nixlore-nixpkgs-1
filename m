From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxterm: 3.14.3 -> 3.15.0
Date: Sun, 17 Mar 2024 22:55:26 +0000
Message-ID: <291870.c2002646464@nixpkgs.nixlore.dev>
In-Reply-To: <291870@nixpkgs.nixlore.dev>
References: <291870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291870#issuecomment-2002646464
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had to downgrade this. After upgrade the `$TERM` env var isn't set and all kind of things are not working.
