From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iosched: init module
Date: Mon, 24 Feb 2025 22:51:55 +0000
Message-ID: <318600.c2679860080@nixpkgs.nixlore.dev>
In-Reply-To: <318600@nixpkgs.nixlore.dev>
References: <318600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318600#issuecomment-2679860080
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified the module to reject values containing a line break, because these are not permitted within udev rules.

I also added a test to check a reasonable module configuration results in a syntactically and semantically correct udev rule set as verified by `udevadm verify --no-style` and that these rules are applied correctly to various block devices.
