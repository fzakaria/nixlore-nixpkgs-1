From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Thu, 13 Jun 2024 01:01:36 +0000
Message-ID: <317840.c2164161621@nixpkgs.nixlore.dev>
In-Reply-To: <317840@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#issuecomment-2164161621
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And a few points for future improvements:
- The lack of `utils.escapeSystemdExecArgs` client unit.
- A nixos test.
