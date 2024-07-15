From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.ydotool: remove invalid systemd directive
Date: Mon, 15 Jul 2024 10:15:29 +0000
Message-ID: <327324.r2177339740@nixpkgs.nixlore.dev>
In-Reply-To: <327324@nixpkgs.nixlore.dev>
References: <327324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327324#pullrequestreview-2177339740
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM. However, I'd prefer to repeat what problem is being fixed in the commit message. For example:
```
programs.ydotool: remove invalid systemd directive

Fixes #327156
```
