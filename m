From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.keyutils: drop
Date: Wed, 17 Dec 2025 13:52:50 +0000
Message-ID: <346520.c3665459719@nixpkgs.nixlore.dev>
In-Reply-To: <346520@nixpkgs.nixlore.dev>
References: <346520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346520#issuecomment-3665459719
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[udiskie uses keyutils as an optional dependency](https://github.com/coldfix/udiskie/blob/b2f05aea9eba9f44ef0067cfe85f4eb12a40c8ad/pyproject.toml#L44) so we might be able to drop it without breaking udiskie (it would just lose the feature)
