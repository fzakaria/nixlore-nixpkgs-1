From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix bcachefs filesystem with symlinks
Date: Fri, 01 Dec 2023 07:15:12 +0000
Message-ID: <268127.c1835585381@nixpkgs.nixlore.dev>
In-Reply-To: <268127@nixpkgs.nixlore.dev>
References: <268127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268127#issuecomment-1835585381
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok seriously, let's figure this out. Only one of our initrd implementations needs to be fixed, presumably because the issue lies elsewhere. Can we please identify that issue? If that's not right, then let's fix the other initrd (but only if we can prove it's a problem)
