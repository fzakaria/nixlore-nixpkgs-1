From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-broker fails to start
Date: Wed, 10 Apr 2024 07:25:30 +0000
Message-ID: <302771.c2046712084@nixpkgs.nixlore.dev>
In-Reply-To: <302771@nixpkgs.nixlore.dev>
References: <302771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302771#issuecomment-2046712084
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `/` filesystem is a ZFS filesystem that gets reset to a blank snapshot at boot.
However, I've realised that my laptop has also gotten this dbus change (without me noticing - so that's good!) and it uses the same ZFS setup, so that is unlikely to be the cause. It is `x86_64-linux` though - unfortunately I don't have a second `aarch64-linux` device to test.

How do I check if I have dbus enabled in stage 1? I have not enabled it consciously at least.
