From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add missing dependencies
Date: Tue, 26 Nov 2024 15:15:04 +0000
Message-ID: <359307.c2501095923@nixpkgs.nixlore.dev>
In-Reply-To: <359307@nixpkgs.nixlore.dev>
References: <359307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359307#issuecomment-2501095923
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, pulled out the nvim-cmp and zenbones lush since we will handle completion sources differently and zenbones it is actually an optional dependency that a user can opt out of.
