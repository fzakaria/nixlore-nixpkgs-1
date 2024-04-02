From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Switch default implementation to broker
Date: Tue, 02 Apr 2024 21:50:16 +0000
Message-ID: <299812.c2033165612@nixpkgs.nixlore.dev>
In-Reply-To: <299812@nixpkgs.nixlore.dev>
References: <299812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299812#issuecomment-2033165612
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for opening a PR. I think it would be sufficient to add `dbus` to `environment.systempackages` in this PR. Currently it only gets included as a `systemd.package`, which still lacks basic dbus cli commands in the current system path. `dbus` is included as a `builtIpnut` in the `dbus-broker` package as well, so the bloat is present already anyway.
