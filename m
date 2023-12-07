From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sticky: 1.17 -> 1.19
Date: Thu, 07 Dec 2023 23:21:47 +0000
Message-ID: <272731.c1846256017@nixpkgs.nixlore.dev>
In-Reply-To: <272731@nixpkgs.nixlore.dev>
References: <272731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272731#issuecomment-1846256017
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not install `share/applications/sticky.desktop`, `share/dbus-1/services/org.x.sticky.service`, etc.

(For the meson changes, having https://github.com/linuxmint/sticky/pull/118/files will be nice otherwise we will actually need lots of hacks)
