From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: #365711 causes EGL to break in sway when using nvidia
Date: Tue, 07 Jan 2025 06:26:08 +0000
Message-ID: <371697.c2574481705@nixpkgs.nixlore.dev>
In-Reply-To: <371697@nixpkgs.nixlore.dev>
References: <371697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371697#issuecomment-2574481705
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst I don't have another (current) nvidia gpu to test, so I can't be certain. My non-expert suspicion is that it affects all sway+nvidia users who accidentally relied on nvidia stable being aliased to latest instead of production. (as was my case)

@NklsCh I'm sure bisecting is very common for a nixos developer, but it's upsetting for a non-developer nixos-user. I don't want my normal daily usage of nixos to involve rebooting 10 times to find an issue that suddenly arose.

As I said, I don't disagree with the change, but I wonder if there's some kind of communication channel where users can be notified of this change.
