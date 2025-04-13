From: "mikitsu" <mikitsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: don't allocate coinciding subuid ranges with autoSubUidGidRange
Date: Sun, 13 Apr 2025 19:08:14 +0000
Message-ID: <386501.c2800081474@nixpkgs.nixlore.dev>
In-Reply-To: <386501@nixpkgs.nixlore.dev>
References: <386501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386501#issuecomment-2800081474
X-GitHub-Login: mikitsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the warning without the `system.stateVersion` gate, as it only triggers when a subuid range actually changes, which shouldn't happen on new systems (and exactly once on old systems).

Are you OK with the text?
