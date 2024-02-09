From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix hardcoded modules path
Date: Fri, 09 Feb 2024 18:29:26 +0000
Message-ID: <286985.c1936412688@nixpkgs.nixlore.dev>
In-Reply-To: <286985@nixpkgs.nixlore.dev>
References: <286985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286985#issuecomment-1936412688
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is a better implementation then what's currently in https://github.com/NixOS/nixpkgs/pull/286330.

Huh? Why was the discussion from the other PR totally ignored here? This PR breaks non-NixOS and also NixOS when the Kernel version in current-system does not match booted-system. Opened [a PR](https://github.com/NixOS/nixpkgs/pull/287544) to fix the latter problem, at least.
