From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.7.0 -> 0.9.0
Date: Fri, 02 May 2025 19:48:35 +0000
Message-ID: <402418.c2847986354@nixpkgs.nixlore.dev>
In-Reply-To: <402418@nixpkgs.nixlore.dev>
References: <402418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402418#issuecomment-2847986354
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That shouldn't happen as those packages aren't encrypted at all. I used https://github.com/0xcaff/ps-nix/blob/master/ps4/LibOrbisPkg/default.nix and was able to run the eboot.bin successfully. Maybe I'll package it and update this PR.
