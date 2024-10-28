From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.9.25 -> 2.0.1
Date: Mon, 28 Oct 2024 09:56:38 +0000
Message-ID: <351772.c2441108155@nixpkgs.nixlore.dev>
In-Reply-To: <351772@nixpkgs.nixlore.dev>
References: <351772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351772#issuecomment-2441108155
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I had a look, and these are basically upstream issues, they need to include json-glib as a dependency into their builds.
I guess we'll need to wait for the upstreams to become compatible with fwupd 2.0.

We could patch in the fix, but I don't think that that's the right thing to do here.
We can find the bug trackers for the different projects and file bugs.
