From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: only set `updateScript` for `ollama`, not `ollama-{rocm,cuda}`
Date: Sun, 29 Sep 2024 23:18:48 +0000
Message-ID: <345375.r2336037667@nixpkgs.nixlore.dev>
In-Reply-To: <345375@nixpkgs.nixlore.dev>
References: <345375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345375#pullrequestreview-2336037667
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Should be fine. Could also compare `pname != "ollama"` as the others are renamed.

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
