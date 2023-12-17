From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.84.2 -> 1.85.1
Date: Sun, 17 Dec 2023 18:07:00 +0000
Message-ID: <274499.c1859239122@nixpkgs.nixlore.dev>
In-Reply-To: <274499@nixpkgs.nixlore.dev>
References: <274499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274499#issuecomment-1859239122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coredumps when opening under plasma5 wayland

see https://github.com/microsoft/vscode/issues/184124#issuecomment-1859273458

Settings ``"window.titleBarStyle": "custom"`` fixes that for me. Lets hope the next version fixes that.
