From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.0 -> 1.5.1-unstable-2024-04-01
Date: Fri, 12 Apr 2024 21:33:20 +0000
Message-ID: <298527.c2052588738@nixpkgs.nixlore.dev>
In-Reply-To: <298527@nixpkgs.nixlore.dev>
References: <298527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298527#issuecomment-2052588738
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
checkFlags = [ "--skip=first_run_prompt_accept" ];
```
Plus a comment on why the test should be skipped should be enough to resolve this right?
