From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolong: init at 1.4.0
Date: Fri, 26 Jul 2024 18:05:01 +0000
Message-ID: <327803.c2253237366@nixpkgs.nixlore.dev>
In-Reply-To: <327803@nixpkgs.nixlore.dev>
References: <327803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327803#issuecomment-2253237366
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg complains about 
```
error: tree-sitter0_21-0.21.3 not supported for interpreter python3.12
```
and `nixpkgs-review pr 327803` reports `Nothing to build`

Manually fetching and building this PR works as expected.
