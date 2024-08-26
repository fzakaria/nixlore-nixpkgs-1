From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QTPass segfaults
Date: Mon, 26 Aug 2024 11:38:00 +0000
Message-ID: <336760.c2309996173@nixpkgs.nixlore.dev>
In-Reply-To: <336760@nixpkgs.nixlore.dev>
References: <336760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336760#issuecomment-2309996173
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where do `NIXPKGS_QT6_QML_IMPORT_PATH` and `QT_PLUGIN_PATH` come from? Those sound like they could break QT apps and I don't have them in my session.

Unset those two and try again.

Could you post the full `env` output (modulo private things)? I smell further env vars that could cause trouble.

> (`...` because value is too long to paste here I guess... store pathes 🤷 )

Paste them anyways, GH will make the verbatim field scrollable.
