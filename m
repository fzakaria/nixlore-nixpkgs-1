From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Fri, 29 Nov 2024 22:29:34 +0000
Message-ID: <357162.c2508709422@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#issuecomment-2508709422
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, do we need to have `ant` be a wrapper?

Not necessarily. The function is there to reduce the amount of copy-paste between phases; I'm not opposed to renaming it to `_ant` or something similar.

The wrapper can be circumvented. Per the docs:

https://github.com/tomodachi94/nixpkgs/blob/enhance/ant/setup-hook/doc/languages-frameworks/ant.section.md#L10-L17
