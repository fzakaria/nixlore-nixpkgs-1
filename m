From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: use wrapGAppsHook3 on Linux
Date: Mon, 16 Sep 2024 12:43:28 +0000
Message-ID: <342296.c2352815356@nixpkgs.nixlore.dev>
In-Reply-To: <342296@nixpkgs.nixlore.dev>
References: <342296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342296#issuecomment-2352815356
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does, but `wrapGApps` is needed for Linux only as MuseScore does not use gtk on macOS.
