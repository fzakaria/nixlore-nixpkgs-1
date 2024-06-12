From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.orftvthek: 0.12.12 -> 1.0.2+matrix.1
Date: Wed, 12 Jun 2024 11:30:59 +0000
Message-ID: <318669.c2162777940@nixpkgs.nixlore.dev>
In-Reply-To: <318669@nixpkgs.nixlore.dev>
References: <318669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318669#issuecomment-2162777940
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aanderse. Thanks for pulling me in. I tried to update the addon, it can be compiled and started in Kodi, but playing video files now requires a proprietary extension "Widevine".

I was having a look and `widevine-cdn` is packaged in Nixpkgs because it is also required by Chromium when playing DRM content. Do you know how to integrate `widevine-cdn` into Kodi? Can I simply require the already existing package to be installed, or does it have to be integrated similar to the other Kodi dependencies?
