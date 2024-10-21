From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions: fix importing clutter
Date: Mon, 21 Oct 2024 06:18:17 +0000
Message-ID: <350152.c2425685385@nixpkgs.nixlore.dev>
In-Reply-To: <350152@nixpkgs.nixlore.dev>
References: <350152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350152#issuecomment-2425685385
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clutter package doesn't seem to ship CoglPango, but the libmutter does. https://github.com/NixOS/nixpkgs/issues/325497#issuecomment-2276042094

I'm not sure if I did correctly
