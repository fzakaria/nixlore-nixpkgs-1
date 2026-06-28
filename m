From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Sun, 28 Jun 2026 13:54:36 +0000
Message-ID: <287308.c4826308205@nixpkgs.nixlore.dev>
In-Reply-To: <287308@nixpkgs.nixlore.dev>
References: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308#issuecomment-4826308205
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think its a good idea to keep the networking.xxx options as an abstraction, especially since many other modules depend on the values of those options to configure their settings. If networking.xxx options were removed and were replaced with the direct options like systemd-networkd or networkmanager, I'm pretty sure that those dependent modules would need to be updated to check and manage all of those potential direct configurations.
