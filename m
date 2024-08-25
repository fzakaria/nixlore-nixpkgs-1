From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_xen: sync with xen meta attributes
Date: Sun, 25 Aug 2024 18:02:02 +0000
Message-ID: <337253.c2308943021@nixpkgs.nixlore.dev>
In-Reply-To: <337253@nixpkgs.nixlore.dev>
References: <337253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337253#issuecomment-2308943021
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue with just adding the maintainers is that the package still appears maintained if Xen is unmaintained. This will be the case for EOL versions of Xen, such as 4.16 in December. For those versions, the usual maintainer list needs to be removed.

Perhaps the QEMU maintainer list should be overwritten entirely, then? Either the QEMU maintainers can meaningfully maintain the package without being heavily involved in Xen, in which case they don’t need removing, or the Xen maintainer team should have complete responsibility over the Xen variant.

Given that the actual Xen package will show as unmaintained, though, I don’t see much benefit in worrying about what `qemu_xen` lists. To be honest I don’t think users pay much attention to maintainer lists in general anyway; all it means is fewer ofborg pings, and frankly the Xen maintainers seem best placed to inform those users that the packages are unsupported anyway; `knownVulnerabilities` is a way bigger hammer than `maintainers`.

Anyway, I guess I’m really saying that it doesn’t matter and you can do whatever you want :)
