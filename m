From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdatachannel: 0.19.5 -> 0.20.2; obs-studio: set `passthru.updateScript`, 30.0.2 -> 30.1.0
Date: Wed, 13 Mar 2024 21:15:40 +0000
Message-ID: <295659.c1995848866@nixpkgs.nixlore.dev>
In-Reply-To: <295659@nixpkgs.nixlore.dev>
References: <295659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295659#issuecomment-1995848866
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


regarding the build errors:
- obs-studio-plugins.advanced-scene-switcher: pretty unclear, seems to be accessing undeclared members?
- obs-studio-plugins.obs-ndi: proprietary/unfree, don't have the file to build this
- obs-studio-plugins.obs-replay-source: uses deprecated API
- obs-studio-plugins.obs-source-clone: uses deprecated API
