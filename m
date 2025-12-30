From: "Stormtroppy" <Stormtroppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Most Window Maker dockapps don't work
Date: Tue, 30 Dec 2025 15:18:24 +0000
Message-ID: <312019.c3699679439@nixpkgs.nixlore.dev>
In-Reply-To: <312019@nixpkgs.nixlore.dev>
References: <312019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312019#issuecomment-3699679439
X-GitHub-Login: Stormtroppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for necroposting but I got wmsm-app to work with this in wmsm-app.nix:
``
NIX_CFLAGS_COMPILE  = [
  "-fcommon"
  "-fgnu89-inline"
  "-I../wmgenral"
];
``
