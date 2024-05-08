From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua54Packages.lgi: mark as broken with Lua versions < 5.1 or >= 5.4
Date: Wed, 08 May 2024 08:05:20 +0000
Message-ID: <309936.c2099990224@nixpkgs.nixlore.dev>
In-Reply-To: <309936@nixpkgs.nixlore.dev>
References: <309936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309936#issuecomment-2099990224
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thank you for the PR. Since the PR mentions lua5.4 is "experimental" support so I would say instead of adding the patch, maybe mark it broken instead . It will make maintainance easier as well: `meta.broken = luaOlder "5.1" || luaAtLeast "5.4";`

Makes absolute sense. Let me amend it.

EDIT: done!
