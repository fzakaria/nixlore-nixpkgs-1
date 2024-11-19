From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: 10.4 -> 10.5.rc0
Date: Tue, 19 Nov 2024 17:52:02 +0000
Message-ID: <357335.c2486378121@nixpkgs.nixlore.dev>
In-Reply-To: <357335@nixpkgs.nixlore.dev>
References: <357335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357335#issuecomment-2486378121
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any objections to updating to a RC? I think it would be nice to have Sage 10.5 in Nixpkgs 24.11 and this is the safest way. It will make a few dependency updates easier too (the `gap` update is necessary, but this will help with `singular` as well and maybe a few others).
