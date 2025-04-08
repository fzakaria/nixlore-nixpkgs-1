From: "nobbele" <nobbele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-server-fetch: init at 2025.3.28
Date: Tue, 08 Apr 2025 23:14:16 +0000
Message-ID: <397217.c2787846109@nixpkgs.nixlore.dev>
In-Reply-To: <397217@nixpkgs.nixlore.dev>
References: <397217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397217#issuecomment-2787846109
X-GitHub-Login: nobbele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, that runs correctly. I'm not too familiar with nixpkgs-review but the issue was when I ran the following on arch linux
$ nixpkgs-review pr 397217
[nix-shell:~/.cache/nixpkgs-review/pr-397217-1]$ mcp-server-fetch
...output sent before
