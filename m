From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: use programs.bash.interactiveShellInit for Bash-specific prompt
Date: Sun, 01 Dec 2024 05:31:26 +0000
Message-ID: <360663.c2509581699@nixpkgs.nixlore.dev>
In-Reply-To: <360663@nixpkgs.nixlore.dev>
References: <360663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360663#issuecomment-2509581699
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path is misleading. This is used for more than Bash: https://github.com/git/git/blob/cc01bad4a9f566cf4453c7edd6b433851b0835e2/contrib/completion/git-prompt.sh
