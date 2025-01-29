From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Wed, 29 Jan 2025 14:45:08 +0000
Message-ID: <373107.c2621854480@nixpkgs.nixlore.dev>
In-Reply-To: <373107@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#issuecomment-2621854480
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's a worse packaging experience than before, even if you ignore overrides. I think we've both made our points on this, and we're just talking in circles now.

It's not a worse packaging experiece, it just removes the magic that **shouldn't be there to start with** (as nothing in nixpkgs does the same nor should).
You simply want a commodity that doesn't nor should exist in nixpkgs. If people want easier packaging of avalonia apps they should package avalonia too and then add it as a dependency. Magic working behind the scenes by `buildDotnetModule` is entirely wrong both in principle and practice.

> The rest of this PR is fine, and I would love to replace runtime deps for avalonia with it, but I still think overrides is the place to do it.

Okay, I'll just bite the bullet since overrides will be nuked after the nuget deps rework PR I'm planning anyways.
