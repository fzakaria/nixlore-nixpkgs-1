From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Sun, 09 Feb 2025 15:42:15 +0000
Message-ID: <380196.c2646363319@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2646363319
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the fix which would make sense is to patch this: [#380196 (comment)](https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2644180361)

disagree given the added maintenance  burden for pretty much zero benefit, not to mention that it doesn't work given it creates a cycle which breaks the build.
