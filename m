From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocketbase: 0.22.13 -> 0.22.14
Date: Sun, 23 Jun 2024 13:52:48 +0000
Message-ID: <321964.c2184998871@nixpkgs.nixlore.dev>
In-Reply-To: <321964@nixpkgs.nixlore.dev>
References: <321964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321964#issuecomment-2184998871
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 321964` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pocketbase

Several dependencies fail to build for me due to "broken pipe", e.g.:
```
github.com/fatih/color: github.com/fatih/color@v1.17.0: Get "https://proxy.golang.org/github.com/fatih/color/@v/v1.17.0.zip": write tcp [REDACTED]:52005->[REDACTED]:443:
```
Any ideas what could be the cause?
