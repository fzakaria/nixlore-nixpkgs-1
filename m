From: "xandaaah" <xandaaah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS installer: Waiting for 1 module(s) timeout
Date: Sun, 07 Sep 2025 18:43:44 +0000
Message-ID: <309706.c3263965886@nixpkgs.nixlore.dev>
In-Reply-To: <309706@nixpkgs.nixlore.dev>
References: <309706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309706#issuecomment-3263965886
X-GitHub-Login: xandaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem on a Hyper-V VM running NixOS. Disabling Cloudflare WARP fixed it.
