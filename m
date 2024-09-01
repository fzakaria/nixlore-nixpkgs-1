From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_xen: sync with xen meta attributes
Date: Sun, 01 Sep 2024 14:31:12 +0000
Message-ID: <337253.c2323366757@nixpkgs.nixlore.dev>
In-Reply-To: <337253@nixpkgs.nixlore.dev>
References: <337253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337253#issuecomment-2323366757
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there are bugs with QEMU Xen, upstream is QEMU, not the Xen project, right?

Many years ago, upstream QEMU didn't have a feature flag for Xen, and you could only get `qemu_xen` by compiling it alongside Xen. Eventually, Xen's modified fork of QEMU was upstreamed and could be enabled with the feature flag we have today. This `qemu_xen` is a part of a normally-functioning Xen, and is therefore maintained by the upstream Xen developers, not the QEMU developers. If there's a `qemu_xen` specific bug, the vendor that fixes it is usually Xen, not QEMU. This PR simply reflects this upstream situation.

> But Xen is just a feature of QEMU, unless I'm misunderstanding.

In this situation, it may be accurate to say the opposite is true.
