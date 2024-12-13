From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: only run shell initialization in /etc/zshenv when RCs are enabled
Date: Fri, 13 Dec 2024 12:53:29 +0000
Message-ID: <354559.c2541402371@nixpkgs.nixlore.dev>
In-Reply-To: <354559@nixpkgs.nixlore.dev>
References: <354559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354559#issuecomment-2541402371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so that it is possible to use `zsh -f` to get a subshell without NixOS' initialization.

Those shells would still have a parent process with all the required envs, right? Otherwise things will probably break on NixOS.

How does that interact with updates? Would we then need to re-open all shells or even relog to get new envs?
