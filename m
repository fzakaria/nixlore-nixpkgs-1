From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce nixfmt on new files and changed files that were already formatted
Date: Tue, 23 Jul 2024 18:29:56 +0000
Message-ID: <326407.c2245959627@nixpkgs.nixlore.dev>
In-Reply-To: <326407@nixpkgs.nixlore.dev>
References: <326407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326407#issuecomment-2245959627
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon This isn't relevant for this PR, since it wouldn't enforce formatting on files that have `/* foo */` comments in them. Furthermore, I don't think it's a blocker for the treewide format PR either, because treesitter also supports `# foo`-style comments for syntax hints.
