From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pcsclite, pcsc{-d,tools}: fix cross, {systemd,udev,dbus}Support flags
Date: Fri, 19 Apr 2024 14:09:07 +0000
Message-ID: <305260.c2066668364@nixpkgs.nixlore.dev>
In-Reply-To: <305260@nixpkgs.nixlore.dev>
References: <305260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305260#issuecomment-2066668364
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built (from x86_64-linux):

 - `pcsc-tools`
 - `pkgsCross.aarch64-multiplatform.pcsc-tools`
 - `pkgsCross.aarch64-multiplatform.pcsc-tools.override { systemdSupport = false; dbusSupport = false;}`
 - `pcsc-tools.override { systemdSupport = false; dbusSupport = false;}`
