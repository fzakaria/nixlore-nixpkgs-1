From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-git: init at 5.11.0
Date: Sun, 10 Dec 2023 16:53:23 +0000
Message-ID: <273259.c1849019012@nixpkgs.nixlore.dev>
In-Reply-To: <273259@nixpkgs.nixlore.dev>
References: <273259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273259#issuecomment-1849019012
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273259` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- go-git

Works, and packaging looks good to me.

I'm a bit confused by the description, which seems to been taken from the projects repo. Based on the description, I'd expect a Go CLI tool that I can replace the git command with, that provides commands like `commit` and `rebase`. Maybe you could clarify for what this tool is actually used? If necessary in the long description.
