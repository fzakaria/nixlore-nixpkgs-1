From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2-bin: simplify updateScript
Date: Thu, 01 Aug 2024 05:07:55 +0000
Message-ID: <329752.c2262043778@nixpkgs.nixlore.dev>
In-Reply-To: <329752@nixpkgs.nixlore.dev>
References: <329752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329752#issuecomment-2262043778
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I think we need to investigate on this change a bit - I noticed that since it was pushed r-ryantm has stopped publishing updates for the package?

Seems like the updateScript is not getting called at all now (no logs).

https://r.ryantm.com/log/pcsx2-bin/
