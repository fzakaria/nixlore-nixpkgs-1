From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: limo: certain icons are missing
Date: Wed, 08 Jan 2025 18:37:54 +0000
Message-ID: <365287.c2578363934@nixpkgs.nixlore.dev>
In-Reply-To: <365287@nixpkgs.nixlore.dev>
References: <365287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365287#issuecomment-2578363934
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to fix it by setting my `QT_QPA_PLATFORMTHEME` to `gtk2` or `gtk3`. I'm on Sway.

Interesting. We could set that in the wrapper script. However I'm unsure if we'd want the value to be conditional, maybe DE-specific? :thinking:
