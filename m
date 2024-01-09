From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Systemd: cosmetic modifications
Date: Tue, 09 Jan 2024 16:54:48 +0000
Message-ID: <271085.c1883423425@nixpkgs.nixlore.dev>
In-Reply-To: <271085@nixpkgs.nixlore.dev>
References: <271085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271085#issuecomment-1883423425
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you are certainly free to "deprecate" this PR by "cherry-picking" the modification.

It is not so hard to convert the `-D<feature>=<value>` strings to `lib.mesonOption feature value` and friends.

Indeed it makes the things way easier in the future: changing a `mesonBool` to `mesonEnable` is easier than changing a cryptic `=true` to `=enabled`.
