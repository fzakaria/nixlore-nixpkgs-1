From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: split dbus into dbus-utils and dbus-daemon for dbus-broker
Date: Tue, 02 Apr 2024 23:15:06 +0000
Message-ID: <300458.c2033267459@nixpkgs.nixlore.dev>
In-Reply-To: <300458@nixpkgs.nixlore.dev>
References: <300458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300458#issuecomment-2033267459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't really do split packages in nixpkgs and since the Daemon is likely neglige small we can just add the standard dbus package to systemPackages.
