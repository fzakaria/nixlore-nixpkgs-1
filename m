From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: set `meta.mainProgram`
Date: Sun, 23 Mar 2025 18:24:49 +0000
Message-ID: <392448.r2708680414@nixpkgs.nixlore.dev>
In-Reply-To: <392448@nixpkgs.nixlore.dev>
References: <392448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392448#pullrequestreview-2708680414
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you please don't move the attribute `platforms` which seems to be at the right place and only add `mainProgram` just before `maintainers` ?

Also, the commit log message and the PR title should be:

```
busybox: set `meta.mainProgram`
```
