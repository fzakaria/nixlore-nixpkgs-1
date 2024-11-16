From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-abbr: 5.8.3 -> 6.0.0
Date: Sat, 16 Nov 2024 11:45:26 +0000
Message-ID: <355512.c2480533655@nixpkgs.nixlore.dev>
In-Reply-To: <355512@nixpkgs.nixlore.dev>
References: <355512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355512#issuecomment-2480533655
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been AFK for a couple of days and I somehow forgot about this PR, apologies.

Also, I am very confused to why `fetchSubmodules = true;` does not work because according to nixpkgs ([fetchFromGitHub](https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub) and [fetchGit](https://nixos.org/manual/nixpkgs/stable/#fetchgit)) manual, it should be fetching the submodules of the repository as intended. (Pst. `fetchFromGitHub` switches to using the appropriate `fetchGit` entry)

I will tinker with this a little later and see if I can fix the issue! Nonetheless, thanks for trying to make it work! :)
