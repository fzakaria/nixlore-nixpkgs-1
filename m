From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Sat, 08 Feb 2025 20:18:55 +0000
Message-ID: <380092.c2645927562@nixpkgs.nixlore.dev>
In-Reply-To: <380092@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#issuecomment-2645927562
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understood, only `plugins` need the new `mainLua`, and the reset can still continue to use `initLua`

LMK if I got it wrong
