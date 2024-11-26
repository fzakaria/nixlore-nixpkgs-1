From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix fhsenv version
Date: Tue, 26 Nov 2024 21:00:58 +0000
Message-ID: <359399.c2501926502@nixpkgs.nixlore.dev>
In-Reply-To: <359399@nixpkgs.nixlore.dev>
References: <359399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359399#issuecomment-2501926502
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears that steam-unwrapped doesn't have a version

`steam-unwrapped` can also be `null`... that is the current problem. I am leaving this as draft until fixed.
