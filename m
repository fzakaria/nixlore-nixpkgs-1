From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: handbrake
Date: Sat, 02 Nov 2024 18:59:40 +0000
Message-ID: <353072.c2453095956@nixpkgs.nixlore.dev>
In-Reply-To: <353072@nixpkgs.nixlore.dev>
References: <353072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353072#issuecomment-2453095956
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the update to xev{e,d} caused some fallout in the forks. I think the best would be to just disable it when the src is < 7.1.

cc @emilazy @jopejoe1
