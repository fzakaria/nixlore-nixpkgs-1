From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.1102 -> 1.1.1154
Date: Thu, 01 Feb 2024 22:34:58 +0000
Message-ID: <278605.c1922401556@nixpkgs.nixlore.dev>
In-Reply-To: <278605@nixpkgs.nixlore.dev>
References: <278605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278605#issuecomment-1922401556
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you right-click a game and select "Create application shortcut", the .desktop file generated points to `$out/lib/ryujinx/Ryujinx.sh`.

https://github.com/Ryujinx/Ryujinx/blob/c94f0fbb8307873f68df982c100d3fb01aa6ccf5/src/Ryujinx.Ui.Common/Helper/ShortcutHelper.cs#L41
