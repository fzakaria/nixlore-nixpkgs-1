From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps to be built from source
Date: Tue, 17 Dec 2024 15:00:52 +0000
Message-ID: <296939.c2548683836@nixpkgs.nixlore.dev>
In-Reply-To: <296939@nixpkgs.nixlore.dev>
References: <296939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296939#issuecomment-2548683836
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More packages that are (seemingly) impossible to build from source:
- `bilibili` isn't *really* a standalone Electron program *per se* and is more like a set of patches to the official Bilibili *Windows* client, which is downloaded and unpacked [via a very convoluted, near-unreproducible build system](https://github.com/msojocs/bilibili-linux/blob/6d8cbf7ffc4a27534b8be60e33cdcc85cea6e5cc/tools/update-bilibili); 
- `tidal-hifi` requires a [version of Electron with Google Widevine support patched in](https://github.com/castlabs/electron-releases) that is quite literally impossible to build ourselves without obtaining a license first, and therefore it makes very little sense to build from source
