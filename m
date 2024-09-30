From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: only set `updateScript` for `ollama`, not `ollama-{rocm,cuda}`
Date: Mon, 30 Sep 2024 22:30:31 +0000
Message-ID: <345375.c2384291761@nixpkgs.nixlore.dev>
In-Reply-To: <345375@nixpkgs.nixlore.dev>
References: <345375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345375#issuecomment-2384291761
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the only thing you worry about is r-ryantm

Are there any bots other than r-ryantm that might be a problem?

If this PR may help, it seems better to merge this as well as adding `ollama-rocm` and `ollama-cuda` to the skip list. Unless there's some reason not to merge this? Maybe this won't actually make any difference?
