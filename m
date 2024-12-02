From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Enable IPv6 by default
Date: Mon, 02 Dec 2024 09:06:01 +0000
Message-ID: <361016.c2510954341@nixpkgs.nixlore.dev>
In-Reply-To: <361016@nixpkgs.nixlore.dev>
References: <361016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361016#issuecomment-2510954341
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@frederictobiasc I agree that these options should probably also be turned on for a better user experience. Avahi is also being used to announce and discover the presence of services on the network via dbus. For instance, pipewire/pulseaudio is able to detect other instances/sinks over the network and make them available automatically. The nss module is not needed for this to work.
