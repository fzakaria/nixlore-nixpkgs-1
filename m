From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Sun, 05 May 2024 16:09:56 +0000
Message-ID: <309293.c2094863630@nixpkgs.nixlore.dev>
In-Reply-To: <309293@nixpkgs.nixlore.dev>
References: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293#issuecomment-2094863630
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New info: I managed to make [tetrio_flatpak](https://github.com/axtloss/tetrio_flatpak) download and install v9, I tried hovering over something to look at the tooltip and **it froze**, this time with the black screen right away: https://files.catbox.moe/i3kj21.mp4 (btw when TETR.IO closes I'm doing it with alt+f4, that's me)

????????

I can't try it outside of NixOS, but it looks like TETR.IO v9 itself is the culprit.

(EDIT: I'm gonna open an issue on [tetrio/issues](https://github.com/tetrio/issues) in the meantime)
(EDIT 2: Here are the [release notes for TETR.IO v9 and past versions](https://tetr.io/about/desktop/history/). With the release, Electron got updated. Might be relevant?)
