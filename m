From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps to be built from source
Date: Fri, 13 Dec 2024 08:26:10 +0000
Message-ID: <296939.c2540856982@nixpkgs.nixlore.dev>
In-Reply-To: <296939@nixpkgs.nixlore.dev>
References: <296939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296939#issuecomment-2540856982
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `yesplaymusic` it seems that [the upstream has been unmaintained for a while](https://github.com/qier222/YesPlayMusic/issues/2344) and is effectively abandonware. I've managed to get it to build but either way it is using *terribly* outdated Node.js and Electron versions, and I think it's better to just drop it.

See #364839
