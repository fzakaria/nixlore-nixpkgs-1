From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 17:31:12 +0000
Message-ID: <318647.c2181197856@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181197856
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @l0b0 and @MattSturgeon I've gotten it to work by making the following changes

Thanks, that's brilliant! Sounds like `src/NexusMods.App/NexusMods.App.csproj` made the difference then, could you explain why that works better than using the sln?

The other lines you removed were only added as failed attempts to solve the runtime issues.

> if you could review it to see if it is and works as expected

I'll take a look as soon as I can get to a suitable machine!
