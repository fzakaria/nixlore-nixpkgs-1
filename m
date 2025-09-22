From: "lordkekz" <lordkekz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Mon, 22 Sep 2025 21:57:21 +0000
Message-ID: <290485.c3321621195@nixpkgs.nixlore.dev>
In-Reply-To: <290485@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#issuecomment-3321621195
X-GitHub-Login: lordkekz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could rest api key from a file be added to this commit? https://docs.syncthing.net/dev/rest.html Likely serves the same purpose as a password and user from keyfile.
> 
> I'm on my phone right now, but can contribute to this PR or submit my own PR later.

I already implemented an option for loading REST API keys in #401900 (issue #401745). That PR is still waiting for review, but it's finished and working on my systems. Merging either this or my PR will force the other to rebase.
