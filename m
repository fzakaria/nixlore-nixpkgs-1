From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: use programs.bash.interactiveShellInit for Bash-specific prompt
Date: Sun, 08 Dec 2024 06:09:48 +0000
Message-ID: <360663.c2525438496@nixpkgs.nixlore.dev>
In-Reply-To: <360663@nixpkgs.nixlore.dev>
References: <360663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360663#issuecomment-2525438496
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script definitely uses Bash-specific features, but it also explicitly has compatibility with Zsh.
