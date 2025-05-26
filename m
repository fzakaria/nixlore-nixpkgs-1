From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ci: eval/tag action does not find maintainers when the main package file is not modified
Date: Mon, 26 May 2025 11:41:05 +0000
Message-ID: <410720.c2909431561@nixpkgs.nixlore.dev>
In-Reply-To: <410720@nixpkgs.nixlore.dev>
References: <410720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410720#issuecomment-2909431561
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #402335 I tackled the same problem for teleport. This can be a solution, but as mentioned in https://github.com/NixOS/nixpkgs/pull/403721#discussion_r2072126377 a solution in `nix-owners` would be better.
