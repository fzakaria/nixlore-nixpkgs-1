From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Fri, 15 Nov 2024 20:55:37 +0000
Message-ID: <354969.c2479909713@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#issuecomment-2479909713
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello,
> 
> Relatively new to nixos, i’ve found that the unstable version has trouble with embeded model api request the actual version dosn’t work with api/embed but seems to work with api/embeding. I am comming from [logancyang/obsidian-copilot#805](https://github.com/logancyang/obsidian-copilot/issues/805)
> 
> Thx, (sorry for my english, i’m french : )

This module is to only package ollama for use with nix and nixos. The issue above sounds it is caused by a change in ollama endpoints which perhaps obsidian-copilot needs to update or discuss with the ollama team. This comment shows the deprecation notice https://github.com/logancyang/obsidian-copilot/issues/805#issuecomment-2477395197
