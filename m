From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: adds maintainer, adds automatic updating
Date: Sun, 01 Sep 2024 14:57:14 +0000
Message-ID: <338768.c2323379170@nixpkgs.nixlore.dev>
In-Reply-To: <338768@nixpkgs.nixlore.dev>
References: <338768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338768#issuecomment-2323379170
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, if upstream effectively won’t support their stable releases and they have known bugs then we should package unstable. If it breaks because of updates… well… we’re working within the constraints of the authors of the software. If you think this is ready we can merge it. I think we should probably backport to 24.05 too given the evident support policy, though I’m not totally confident.

cc @sumnerevans in case there is anything more to add on the upstream end
