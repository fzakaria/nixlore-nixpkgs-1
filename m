From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop(aarch64-linux): 7.36.0 -> 7.46.0-1 from COPR
Date: Sun, 23 Feb 2025 20:07:55 +0000
Message-ID: <384032.c2677089983@nixpkgs.nixlore.dev>
In-Reply-To: <384032@nixpkgs.nixlore.dev>
References: <384032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384032#issuecomment-2677089983
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tested this locally on asahi linux based nixos with macbook air m2.
> 
> It ran fine for about a minute and then I encountered this and the program froze and closed:

This is probably related to https://github.com/signalapp/Signal-Desktop/issues/7166 as noted in the linked comment. To work around this you may pass `--js-flags=--no-decommit-pooled-pages` flag to the binary.
