From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gcal,git-cola}: set meta.mainProgram
Date: Thu, 04 Jul 2024 14:58:07 +0000
Message-ID: <324569.c2209182632@nixpkgs.nixlore.dev>
In-Reply-To: <324569@nixpkgs.nixlore.dev>
References: <324569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324569#issuecomment-2209182632
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On another note we already have `awaiting_merger` and `needs_merger` is kind of redundant. Can we remove any of the two? @Mic92 

We can drop both. I think they are leftover artifacts from the Marvin review bot.
