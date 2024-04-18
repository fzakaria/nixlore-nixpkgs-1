From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.3 -> 1.0.0-beta.4
Date: Thu, 18 Apr 2024 08:17:47 +0000
Message-ID: <304747.c2063297866@nixpkgs.nixlore.dev>
In-Reply-To: <304747@nixpkgs.nixlore.dev>
References: <304747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304747#issuecomment-2063297866
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me try to fix first.

Looks like it fixed the issue. aarch64-darwin will not work due to cross
compilation issue, so I guess we can merge the PR!
