From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: bring back buildPython*.override
Date: Wed, 22 Oct 2025 19:46:01 +0000
Message-ID: <366593.c3433968181@nixpkgs.nixlore.dev>
In-Reply-To: <366593@nixpkgs.nixlore.dev>
References: <366593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366593#issuecomment-3433968181
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the backport label back; I think it's important that the python build helpers remain in sync across all supported releases. Otherwise, we can't backport changes to any package that depends on a `buildPython*` feature that hasn't itself been backported.
