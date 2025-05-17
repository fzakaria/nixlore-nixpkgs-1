From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: q2pro: fails to create SDL window
Date: Sat, 17 May 2025 13:17:56 +0000
Message-ID: <407056.c2888388310@nixpkgs.nixlore.dev>
In-Reply-To: <407056@nixpkgs.nixlore.dev>
References: <407056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407056#issuecomment-2888388310
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit was bumping `sdl2-compat` from 2.32.52 to 2.32.54, since then it has been bumped again to 2.32.56. Could you check if this still happens on latest unstable?
