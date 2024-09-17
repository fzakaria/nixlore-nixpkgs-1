From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoscan: 0-unstable-2024-08-25 -> 0.1.0
Date: Tue, 17 Sep 2024 14:23:55 +0000
Message-ID: <342386.c2356004269@nixpkgs.nixlore.dev>
In-Reply-To: <342386@nixpkgs.nixlore.dev>
References: <342386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342386#issuecomment-2356004269
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff, this probably needs an `updateScript`, since AFAIK the update bot won't notice new releases otherwise: without `updateScript` it would rely on Repology... which only knows of nixpkgs as an up-to-date source for this tool
