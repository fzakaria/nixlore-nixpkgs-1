From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.13.0 -> 6.14.0
Date: Tue, 18 Mar 2025 16:53:18 +0000
Message-ID: <390090.c2734011700@nixpkgs.nixlore.dev>
In-Reply-To: <390090@nixpkgs.nixlore.dev>
References: <390090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390090#issuecomment-2734011700
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thanks for the PR.

There is a very specific way you need to write your commit messages for nixpkgs.
You can see a previous example: https://github.com/NixOS/nixpkgs/pull/363379/commits
And the docs: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

TBH, I'm not sure what the failing check is about. Did you create your branch from master? It says you should be targeting master, which is what I see in the UI. So that seems a bit strange.
