From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: prevent propagating inputs
Date: Tue, 22 Oct 2024 20:42:34 +0000
Message-ID: <300186.c2430225103@nixpkgs.nixlore.dev>
In-Reply-To: <300186@nixpkgs.nixlore.dev>
References: <300186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300186#issuecomment-2430225103
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-300186-1]$ nix-shell -I nixpgks=nixpkgs/ -p awscli2

[nix-shell:~/.cache/nixpkgs-review/pr-300186-1]$ echo $PYTHONPATH

```
