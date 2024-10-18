From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wooting-udev-rules: add rules for Wooting 80HE
Date: Fri, 18 Oct 2024 14:03:30 +0000
Message-ID: <344009.c2422554336@nixpkgs.nixlore.dev>
In-Reply-To: <344009@nixpkgs.nixlore.dev>
References: <344009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344009#issuecomment-2422554336
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, I looked at [the source](https://help.wooting.io/article/147-configuring-device-access-for-wootility-under-linux-udev-rules) for udev rules, and they are different in two ways:

1. The use of `uaccess`, as mentioned in the PR description
2. The ruleset is quite a bit leaner do to a broad rule applying to all devices with Wooting's vendor ID (`31e3`).

Would love input from maintainers or users of Wooting devices on whether we should switch to the official ruleset. Among another things, it should make maintenance easier, as we won't have to add every new device.
