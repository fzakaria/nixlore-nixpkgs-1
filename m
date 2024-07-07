From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: remove FOD
Date: Sun, 07 Jul 2024 20:09:47 +0000
Message-ID: <325301.c2212557351@nixpkgs.nixlore.dev>
In-Reply-To: <325301@nixpkgs.nixlore.dev>
References: <325301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325301#issuecomment-2212557351
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, assuming the store path contents are the same, all three store paths would have the same NarHash, and point to the same NAR.
