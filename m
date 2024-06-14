From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: add glibc.dev to default includes
Date: Fri, 14 Jun 2024 14:41:11 +0000
Message-ID: <319033.c2168191531@nixpkgs.nixlore.dev>
In-Reply-To: <319033@nixpkgs.nixlore.dev>
References: <319033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319033#issuecomment-2168191531
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done the work in https://github.com/NixOS/nixpkgs/pull/319836 so closing this (marked you as co-author of the glibc headers patch)

Please check!

For kernel headers I've considered redoing the extraction ourselves (the problem is just that "it's hard to get right", not that it's insecure in itself), but I think that'll require more discussions so I just hid the warning for now; will open an issue to discuss this upstream tomorrow.
