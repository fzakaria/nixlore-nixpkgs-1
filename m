From: "jack-avery" <jack-avery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rcon: init at 2.4.9
Date: Tue, 13 Jan 2026 19:55:29 +0000
Message-ID: <423385.c3746278127@nixpkgs.nixlore.dev>
In-Reply-To: <423385@nixpkgs.nixlore.dev>
References: <423385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423385#issuecomment-3746278127
X-GitHub-Login: jack-avery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream project has been archived. Do you think it is still worth packaging?

It doesn't seem like anyone has picked up maintenance. For specifically my use cases, I haven't had problems in using this version, despite the reported issues.

Personally, the rcon protocol itself does not move at all to my knowledge. I'm of the belief that merging it would be OK, but it does have known issues that don't seem like they will be fixed.

I may pick up maintenance in the future given I can find the time to familiarize myself with the codebase but no promises at this time.
