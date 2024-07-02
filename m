From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Tue, 02 Jul 2024 14:30:11 +0000
Message-ID: <323696.c2203376218@nixpkgs.nixlore.dev>
In-Reply-To: <323696@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#issuecomment-2203376218
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> see for example lshw vs bitcoin and a few others

That's `withGui`, just an option to decide whether to include gui or not, and is often passed as an argument to build tools. The `withGui` in this package is actually building another package. They have different sourceRoots and different dependencies. Calling it `withGui` is quite misleading.

Yes, there are more cursed examples, see `catppuccin` (although I do want to remove that stuff for a long time)
