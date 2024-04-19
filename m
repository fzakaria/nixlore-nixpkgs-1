From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-broker fails to start
Date: Fri, 19 Apr 2024 11:14:18 +0000
Message-ID: <302771.c2066356320@nixpkgs.nixlore.dev>
In-Reply-To: <302771@nixpkgs.nixlore.dev>
References: <302771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302771#issuecomment-2066356320
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg you are probably right. Or we just restict it to x64 only, since it seems to be a arm problem only.

I wasn't able to reproduce on any x64 device (tried a bunch of different devices). However I don't have an arm device for testing.

@SFrijters have you any dbus broker or related error logs. It seems strange to me that dbus broker wouldn't only on arm devices without any logs.
