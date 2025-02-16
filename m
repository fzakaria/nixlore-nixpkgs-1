From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus.ui: 0.7 -> incus-0.14.6, rename to incus-ui-canonical
Date: Sun, 16 Feb 2025 13:04:44 +0000
Message-ID: <382440.c2661423494@nixpkgs.nixlore.dev>
In-Reply-To: <382440@nixpkgs.nixlore.dev>
References: <382440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382440#issuecomment-2661423494
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m on mobile so can’t check all-packages, but if I’m remembering correctly this package doesn’t have a top-level attribute. Should probably consider moving it to a standalone package since it doesn’t depend on incus.
