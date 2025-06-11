From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: add darwin to platforms for non darwin platforms
Date: Wed, 11 Jun 2025 14:54:57 +0000
Message-ID: <412303.c2963159801@nixpkgs.nixlore.dev>
In-Reply-To: <412303@nixpkgs.nixlore.dev>
References: <412303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412303#issuecomment-2963159801
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Wouldn't it make sense to meld the two lists for `electron` and `electron-bin`, instead of explicitly adding `darwin` unconditionally?
