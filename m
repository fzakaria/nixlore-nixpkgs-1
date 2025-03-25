From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttv: fix build with gcc14
Date: Tue, 25 Mar 2025 22:06:02 +0000
Message-ID: <393190.c2752657339@nixpkgs.nixlore.dev>
In-Reply-To: <393190@nixpkgs.nixlore.dev>
References: <393190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393190#issuecomment-2752657339
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to find what appears to be a stable url to raw patch from:
https://git.lttng.org/?p=lttv.git;a=summary
https://git.lttng.org/?p=lttv.git;a=patch;h=6b9d59fe4cc1dc943501ab6ede93856b2f06c3ce
Changed to `fetchpatch` with that.
