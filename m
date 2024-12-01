From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ndppd race condition with network interface renaming
Date: Sun, 01 Dec 2024 05:04:26 +0000
Message-ID: <360393.c2509574596@nixpkgs.nixlore.dev>
In-Reply-To: <360393@nixpkgs.nixlore.dev>
References: <360393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360393#issuecomment-2509574596
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would depending on `sys-subsystem-net-devices-<ifname>.device` be an appropriate fix for this issue?

Another issue here are interfaces tied to hotplug devices that come and go. So I do agree that `network.target` is probably also technically not correct.
