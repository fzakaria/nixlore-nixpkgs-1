From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nv-codec-headers: recreate under by-name"
Date: Sun, 07 Jul 2024 23:22:55 +0000
Message-ID: <325242.c2212612979@nixpkgs.nixlore.dev>
In-Reply-To: <325242@nixpkgs.nixlore.dev>
References: <325242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325242#issuecomment-2212612979
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue was just having `sources` being present in the override-able argument list.

This was intentional: the source list is treated as part of calling interface.
