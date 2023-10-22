From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feat: Add catchuptvandmore and dependencies
Date: Sun, 22 Oct 2023 21:24:54 +0000
Message-ID: <262693.c1774202925@nixpkgs.nixlore.dev>
In-Reply-To: <262693@nixpkgs.nixlore.dev>
References: <262693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262693#issuecomment-1774202925
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i pushed a couple more fixes so the addon will actually run now

i had success playing some videos, but failures trying to play many more
some failures were errors in the streams, some failures seemed to be out of date code, and others i didn't understand what was wrong

example: `AttributeError: module 'kodi_six.xbmc' has no attribute 'translatePath'`

i suggest you pull my commit into your branch and try the application... see how it goes

let me know if you need any more help
