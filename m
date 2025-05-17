From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimdall: Bring back the other platforms
Date: Sat, 17 May 2025 09:54:29 +0000
Message-ID: <407464.c2888260527@nixpkgs.nixlore.dev>
In-Reply-To: <407464@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464#issuecomment-2888260527
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> btw I also opened #406611

The `heimdall-udev-rules` package seems somewhat useful, would you mind if I pick it over? Currently, I believe the rules there are entirely covered by the `android-udev-rules` package already, but given that systemd will provide the ADB and fastboot rules rules starting with 258 that package might be obsoleted soon.
