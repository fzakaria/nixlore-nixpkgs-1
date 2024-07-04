From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] home-assistant: 2024.6.4 -> 2024.7.0
Date: Thu, 04 Jul 2024 01:39:32 +0000
Message-ID: <324398.c2207843166@nixpkgs.nixlore.dev>
In-Reply-To: <324398@nixpkgs.nixlore.dev>
References: <324398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324398#issuecomment-2207843166
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think hexa knows what he is doing in that case :)

Just out of curiosity, can you explain why `staging-next` is the correct branch? I would have thought that since this triggers a mass rebuild and isn't designed to fix build errors in `staging-next`, it should go in `staging`. Is there something I'm not understanding / unaware of?
