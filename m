From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [25.05] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Thu, 10 Jul 2025 20:18:27 +0000
Message-ID: <421135.c3058927058@nixpkgs.nixlore.dev>
In-Reply-To: <421135@nixpkgs.nixlore.dev>
References: <421135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421135#issuecomment-3058927058
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the current version ([8aae88f](https://github.com/NixOS/nixpkgs/commit/8aae88f5984848f6ecfa210d80c308d828ba23ab)) is missing [8f7a6ec](https://github.com/NixOS/nixpkgs/commit/8f7a6eca02c63f7e5e0693f464857b0a8a2a83ad) and [7c48977](https://github.com/NixOS/nixpkgs/commit/7c48977c0c139bd16121cb882861f31ebc73180d)?

Intentionally so:
- `dbus` plugin already got set to broken somewhere between the original PR and the backport PR "rework"
- `net` plugin still works on 25.05
