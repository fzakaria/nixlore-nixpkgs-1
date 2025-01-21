From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-remote-ssh: Use $VSCODE_AGENT_FOLDER instead of ~/.vscode-server to unbreak insiders
Date: Tue, 21 Jan 2025 07:44:39 +0000
Message-ID: <371839.c2603873809@nixpkgs.nixlore.dev>
In-Reply-To: <371839@nixpkgs.nixlore.dev>
References: <371839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371839#issuecomment-2603873809
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the details.

I've got a question, how sure can you be that the variable `$VSCODE_AGENT_FOLDER` exist? What if it does not?
