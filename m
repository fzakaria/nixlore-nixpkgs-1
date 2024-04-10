From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-broker fails to start
Date: Wed, 10 Apr 2024 04:20:20 +0000
Message-ID: <302771.c2046512365@nixpkgs.nixlore.dev>
In-Reply-To: <302771@nixpkgs.nixlore.dev>
References: <302771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302771#issuecomment-2046512365
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone test if dbus broker runs correctly on a Raspberry or any other aarch64 device?

@SFrijters With "ephemeral root file system" do you mean tmpfs Filesystem? Maybe mounting dbus and dbus-broker relevant paths to a persistent Filesystem could help.

Also do you have dbus enabled in stage 1?
