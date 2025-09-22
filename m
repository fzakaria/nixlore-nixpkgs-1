From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: upgrade default config
Date: Mon, 22 Sep 2025 14:10:22 +0000
Message-ID: <420722.c3319279506@nixpkgs.nixlore.dev>
In-Reply-To: <420722@nixpkgs.nixlore.dev>
References: <420722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420722#issuecomment-3319279506
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just meant to say the option didn't get backported. Actually other configs already needed the changes in this PR before v0.12.5. So we probably should see if we can backport this, but it's a breaking change and @SchweGELBin was probably not aware of the break with the update since he is on unstable

That's also how I understand it, thanks for the clarification.

Figuring out breaking changes in 0.x.x. versions is no fun.
