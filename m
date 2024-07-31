From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Wed, 31 Jul 2024 15:26:54 +0000
Message-ID: <303010.c2260791918@nixpkgs.nixlore.dev>
In-Reply-To: <303010@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#issuecomment-2260791918
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing because of a missing dependency (`Carbon`, IIRC), maybe you could already have a look by just adding this missing dep only if it's Darwin? You could also look in `nixpkgs` how it's done elsewhere? (Maybe a quick search on the missing dependency in the tree will tell you more).

To trigger the build on Darwin, just add a comment in the thread: `@ofborg build fyne`.
