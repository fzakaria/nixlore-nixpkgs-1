From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: 0.48.8 -> 0.48.9
Date: Wed, 23 Apr 2025 18:54:03 +0000
Message-ID: <400632.c2825220840@nixpkgs.nixlore.dev>
In-Reply-To: <400632@nixpkgs.nixlore.dev>
References: <400632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400632#issuecomment-2825220840
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I test this

Using vscode? If so:
1. Install the "GitHub Pull Requests" extension
2. Run "Check out Pull Request by number" and enter the PR number
3. Once that's done, open a terminal. 
4. Run `NIXPKGS_ALLOW_UNFREE=1 nix-build -A code-cursor`
5. It will print a `/nix/store/...` reference at the end. Copy that.
6. Paste the reference followed by `/bin/cursor` to launch the new editor.

You only need `NIXPKGS_ALLOW_UNFREE=1` for packages that aren't open source.
