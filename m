From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Sun, 23 Mar 2025 23:17:49 +0000
Message-ID: <392471.c2746541773@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#issuecomment-2746541773
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the overall direction. What's needed to undraft this?

I just wanted to double check on what we wanted to do with handling those overrides that might be unnecessary. Was going to either:

1. Drop them completely and we try to fix nixvim asap
2. Move them to the `luaPackagePlugins` file, until we know if they are safe to drop. 

Got distracted with some home-manager stuff while I was working on this.
