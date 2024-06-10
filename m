From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decibels: init at 46.0
Date: Mon, 10 Jun 2024 08:36:37 +0000
Message-ID: <318708.c2157714514@nixpkgs.nixlore.dev>
In-Reply-To: <318708@nixpkgs.nixlore.dev>
References: <318708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318708#issuecomment-2157714514
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo does not compile on Darwin due to a broken dependency:

```Package ‘spidermonkey-115.9.1’ in /Users/admin/.cache/nixpkgs-review/pr-318708/nixpkgs/pkgs/development/interpreters/spidermonkey/common.nix:191 is marked as broken, refusing to evaluate.```

It's probably best to mark it as broken for the platform, or just restrict platforms to `unix - darwin`.
