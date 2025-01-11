From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ls: cleanup
Date: Sat, 11 Jan 2025 14:36:32 +0000
Message-ID: <372936.c2585288635@nixpkgs.nixlore.dev>
In-Reply-To: <372936@nixpkgs.nixlore.dev>
References: <372936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372936#issuecomment-2585288635
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/b5da2e499d9ef8c0d94b171b2320778698ec478d/pkgs/by-name/ll/llm-ls/package.nix#L11-L20

Why are you re-adding back `rec` in opposition to `let ... in ...`? Correct me if I'm wrong but `rec` should always be avoided unless it's it's impossible?

https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec
