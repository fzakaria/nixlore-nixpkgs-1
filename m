From: "ljuzig" <ljuzig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Tue, 11 Mar 2025 19:44:44 +0000
Message-ID: <387294.c2715518244@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2715518244
X-GitHub-Login: ljuzig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume this might break electron versions below 35. Should we conditionalize?

I can try to build it with `133` as int in the `info.json` and get back to you.

~Also, why `133` and not `134`? Electron 35 shoud have `Chromium v134`.
Running the built electron still get me Chromium v134 tho:
`Electron v35.0.1 | Chromium v134.0.6998.44 | Node v22.14.0 | v8 v13.4.114.14-electron.0`~

EDIT: the version number is for node modules ABI (Application Binary Interface), not for chromium.
