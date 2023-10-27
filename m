From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Fri, 27 Oct 2023 22:24:27 +0000
Message-ID: <263111.c1783573981@nixpkgs.nixlore.dev>
In-Reply-To: <263111@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#issuecomment-1783573981
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You *can* of course use the full `lib.optionals` but this way it becomes easier for an erroneous `lib.optional` to sneak its way in.
