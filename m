From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.100 -> 1.11.102
Date: Wed, 28 May 2025 19:15:23 +0000
Message-ID: <410555.c2917360163@nixpkgs.nixlore.dev>
In-Reply-To: <410555@nixpkgs.nixlore.dev>
References: <410555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410555#issuecomment-2917360163
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream (`element-desktop`) [has added a comment](https://github.com/element-hq/element-desktop/pull/2227/files#diff-2717c7fb31c2070dd96f07394997809bc9be7f3fff03ab638db696cc480f39b6R240-R246) linking an upstream of upstream (`electron`) issue regarding this:

> Linux safeStorage support is hellish, the support varies on the Desktop Environment used rather than the store itself.

https://github.com/electron/electron/issues/39789
Plus: https://github.com/microsoft/vscode/issues/185212
