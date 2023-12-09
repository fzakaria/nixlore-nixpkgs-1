From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious warnings about unbound STARSHIP_PREEXEC_READY variable at terminal startup
Date: Sat, 09 Dec 2023 14:56:56 +0000
Message-ID: <272444.c1848431626@nixpkgs.nixlore.dev>
In-Reply-To: <272444@nixpkgs.nixlore.dev>
References: <272444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272444#issuecomment-1848431626
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I am missing something, but you are the one who approved upstream PR to fix it back in September:
https://github.com/starship/starship/pull/5438
So waiting for `1.17.0` starship version with that fix seems like the best solution.
Or set `STARSHIP_PREEXEC_READY` yourself to avoid it in the meantime.
