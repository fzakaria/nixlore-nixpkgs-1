From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus: add support for soft daemon restarts
Date: Wed, 08 May 2024 22:38:25 +0000
Message-ID: <307039.c2101614096@nixpkgs.nixlore.dev>
In-Reply-To: <307039@nixpkgs.nixlore.dev>
References: <307039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307039#issuecomment-2101614096
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about `softRestart` or `softReload`?

Thanks for the suggestion. I've updated it to softDaemonRestart and made it the default.
