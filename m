From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: 0.2.0 -> 0.2.1
Date: Thu, 30 May 2024 07:59:18 +0000
Message-ID: <315310.c2138909733@nixpkgs.nixlore.dev>
In-Reply-To: <315310@nixpkgs.nixlore.dev>
References: <315310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315310#issuecomment-2138909733
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

> however there is now room here to refactor the build to be more like catppuccin-gtk

Now would indeed be a good time for refactors. What exactly do you have in mind?

Personally, I don't think the build time is too much of an issue since the outputs are cached on Nixpkgs' binary cache.
