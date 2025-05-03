From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: merkuro: Contact system tray item is broken
Date: Sat, 03 May 2025 22:16:18 +0000
Message-ID: <403952.c2848832870@nixpkgs.nixlore.dev>
In-Reply-To: <403952@nixpkgs.nixlore.dev>
References: <403952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403952#issuecomment-2848832870
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sort of. It does show a list... but it's https urls? And clicking on one crashes plasmashell. But at least it clearly finds the QML resources it was complaining about - I suspect the rest is actual upstream problems.

However I'm surprised that adding kcontacts was neceessary considering that I had `programs.kde-pim.kontact` enabled already.
