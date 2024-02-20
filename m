From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: fix xdg-desktop-portal-cosmic path
Date: Tue, 20 Feb 2024 02:42:16 +0000
Message-ID: <290001.c1953396634@nixpkgs.nixlore.dev>
In-Reply-To: <290001@nixpkgs.nixlore.dev>
References: <290001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290001#issuecomment-1953396634
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need to add `meta.mainProgram` to xdg-desktop-portal-cosmic for this, like https://github.com/NixOS/nixpkgs/commit/42f4a7bb436b2a34dee2cb4b33dbefaf882df327

Edit: Oops I just noticed #290004. I'll merge that one and request a new ofborg eval (these would have been acceptable to go in one PR, since it does prevent this PR from cleanly evaluating until the other is merged)
