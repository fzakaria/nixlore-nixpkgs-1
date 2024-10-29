From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.9.25 -> 2.0.1
Date: Tue, 29 Oct 2024 18:34:58 +0000
Message-ID: <351772.c2445052569@nixpkgs.nixlore.dev>
In-Reply-To: <351772@nixpkgs.nixlore.dev>
References: <351772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351772#issuecomment-2445052569
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, https://github.com/fwupd/fwupd/pull/7994 should fix the issue with applications building against libfwupd and not finding json-glib.

There are still several failures due to changes in fwupd. I think the gnome failures are fixed on staging-next, I'm not sure about the kde and pantheon ones.
