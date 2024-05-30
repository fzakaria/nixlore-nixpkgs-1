From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport staging-24.05] gst_all_1.*,python3Packages.gst-python: 1.24.2 -> 1.24.3
Date: Thu, 30 May 2024 23:51:24 +0000
Message-ID: <315079.c2141014835@nixpkgs.nixlore.dev>
In-Reply-To: <315079@nixpkgs.nixlore.dev>
References: <315079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315079#issuecomment-2141014835
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to release-24.05 for testing, successfully built all `.*gst.*` on macos 12 x86_64, all `.*gst.*` that didn't require webkitgtk (long build) on nixos x86_64.
