From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{ffmpeg-light,opencv{,-extra}}: remove overrides
Date: Thu, 22 Aug 2024 08:36:32 +0000
Message-ID: <336110.c2304096663@nixpkgs.nixlore.dev>
In-Reply-To: <336110@nixpkgs.nixlore.dev>
References: <336110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336110#issuecomment-2304096663
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I am a bit uncertain about this. Because I don’t understand the whole situation.

Are these Haskell packages basically obsolete because they rely on a systems library which is deprecated and gone for good?

Or is it to be expected that these libraries will become usable again at which point we need to re-add these overrides?

Well, looking at the overrides probably none of them will stay as is so I assume we can drop them.
Anyway can you please also remove the referenced patch so that we don’t have dangling files?
