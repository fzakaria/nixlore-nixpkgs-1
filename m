From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add which to stdenv
Date: Tue, 03 Sep 2024 03:08:47 +0000
Message-ID: <339152.c2325527228@nixpkgs.nixlore.dev>
In-Reply-To: <339152@nixpkgs.nixlore.dev>
References: <339152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339152#issuecomment-2325527228
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd think `which` is a very rarely used, and don't see much benefit in the command while packaging. Most programs would just execute whatever's on path or use an absolute path that's hardcoded if they care about the location.

The real question is why do you need `which`, and why do you need it _in the stdenv which affects every single package_?
