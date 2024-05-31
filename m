From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: Fix QTile restart environment
Date: Fri, 31 May 2024 14:41:22 +0000
Message-ID: <299843.c2142410232@nixpkgs.nixlore.dev>
In-Reply-To: <299843@nixpkgs.nixlore.dev>
References: <299843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299843#issuecomment-2142410232
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not related to qtile-extras, the issue can be reproduced even without that config patch

I think the command check at the end is wrong, but i dont know what to replace it with.

The test i proposed is not working, but it provide a test to start from (moving to qtile folder, setting config with patch). I would be nice if we made it work to ensure qtile can properly restart (with extra packages too)

Poor wording made it seem finished, my bad :sweat_smile: 
I Edited the comment and patch to reflect it's wip

Of course **it's non-blocking** btw
