From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbguard-notifier: set meta.mainProgram
Date: Mon, 24 Feb 2025 14:55:18 +0000
Message-ID: <384735.c2678702777@nixpkgs.nixlore.dev>
In-Reply-To: <384735@nixpkgs.nixlore.dev>
References: <384735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384735#issuecomment-2678702777
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question, from what I saw earlier you would run the `usbguard-notifier` in a daemon, so I assumed this should be the main program. I don't really know how to use the cli program. Maybe it just doesn't use the notification daemon of the graphical interface. Maybe the maintainer can answer this question.

Anyway, when using `lib.getExe` right now, it points to usbguard-notifier, so this behavior will not change.
