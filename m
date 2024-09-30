From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scarab crashes on startup
Date: Mon, 30 Sep 2024 04:14:29 +0000
Message-ID: <345038.c2381971282@nixpkgs.nixlore.dev>
In-Reply-To: <345038@nixpkgs.nixlore.dev>
References: <345038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345038#issuecomment-2381971282
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strange, I was just changing `projectFile` to `Scarab/Scarab.csproj` instead of `Scarab.sln` as a part of another change, and I noticed that this change seemed to fix the issue... Can you confirm?

Yep, that fixes it. *No* idea why, but then I'm not a .NET person…
