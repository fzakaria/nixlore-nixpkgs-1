From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove Mesa from more closures by replacing full xorgserver with xvfb
Date: Sun, 23 Jun 2024 11:43:00 +0000
Message-ID: <321942.c2184955295@nixpkgs.nixlore.dev>
In-Reply-To: <321942@nixpkgs.nixlore.dev>
References: <321942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321942#issuecomment-2184955295
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets Mesa reverse closure from ~1000 packages including channel blockers on Darwin to 18 (eighteen), and from over 7000 to just over 1000 on Linux.
