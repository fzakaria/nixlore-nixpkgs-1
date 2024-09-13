From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.systemd-initrd-bridge: fix failing test
Date: Fri, 13 Sep 2024 13:54:04 +0000
Message-ID: <341298.c2349022083@nixpkgs.nixlore.dev>
In-Reply-To: <341298@nixpkgs.nixlore.dev>
References: <341298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341298#issuecomment-2349022083
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setting of ipv4 addresses to empty was working (but obviously only for ipv4). I decided to remove those lines and use `assignIP = false` instead, as it's more terse and works for both ipv4 and ipv6.
