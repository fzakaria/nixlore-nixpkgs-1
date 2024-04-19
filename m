From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-broker fails to start
Date: Fri, 19 Apr 2024 11:23:43 +0000
Message-ID: <302771.c2066369889@nixpkgs.nixlore.dev>
In-Reply-To: <302771@nixpkgs.nixlore.dev>
References: <302771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302771#issuecomment-2066369889
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LDprg I don't have better logs at this time. https://github.com/NixOS/nixpkgs/pull/303639 (v36) promises better error messages so that may shed some light if that gets merged. Unfortunately my Raspberry Pi is normally headless (and a 'critical' part of my LAN - DNS server and such) so fiddling with things that involve rebooting and selecting boot generations is a pain.
