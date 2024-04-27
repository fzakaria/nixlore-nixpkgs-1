From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {SDL2_mixer,SDL2_net}: adopted by AndersonTorres
Date: Sat, 27 Apr 2024 14:52:34 +0000
Message-ID: <307078.c2080834481@nixpkgs.nixlore.dev>
In-Reply-To: <307078@nixpkgs.nixlore.dev>
References: <307078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307078#issuecomment-2080834481
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package files are not moved but deleted and created. Could you check it again?

This is how Git works, unfortunately. It renders big changes as "delete-then-recreate".

If you look at each individual commit, you will see clearly the files being explicitly moved instead of deleted-then-recreated.
