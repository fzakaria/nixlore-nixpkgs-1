From: "alex-tee" <alex-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-rc.1
Date: Sun, 28 Apr 2024 13:52:25 +0000
Message-ID: <306959.c2081491456@nixpkgs.nixlore.dev>
In-Reply-To: <306959@nixpkgs.nixlore.dev>
References: <306959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306959#issuecomment-2081491456
X-GitHub-Login: alex-tee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream maintainer here, thanks for packaging this. Some feedback below.

These can/should be removed:
sdl2, appstream-glib, breeze-icons, faust2lv2 (plugins are already compiled into C++), libgtop, libsass (only sassc is needed as a native build input), libsoundio, libxml2, pandoc, pcre (only pcre2 is needed), serd, sord, sratom

These should be moved to native build input ("make" dependencies):
guile, chromaprint, help2man, flex, jq (why is this needed?), lilv
