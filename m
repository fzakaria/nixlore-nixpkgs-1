From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_29-bin: mark as insecure because it's EOL, electron-source.electron_29: remove as it's EOL
Date: Mon, 26 Aug 2024 06:51:06 +0000
Message-ID: <335850.c2309463333@nixpkgs.nixlore.dev>
In-Reply-To: <335850@nixpkgs.nixlore.dev>
References: <335850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335850#issuecomment-2309463333
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’d be nice :) But if there’s no active maintainers for a package we’ll probably run into the same situation with them again next time an Electron version goes EOL, so if you don’t want to adopt any of them and no maintainer appears to sort them out it might be better in the long run to let nature take its course.

(Hypocritical of me to say given the amount of time I’ve spent patching abandoned packages for newer FFmpegs lately, though…)
