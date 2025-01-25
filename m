From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] julia_110{,-bin}: 1.10.4 -> 1.10.8
Date: Sat, 25 Jan 2025 10:08:13 +0000
Message-ID: <361201.c2613908131@nixpkgs.nixlore.dev>
In-Reply-To: <361201@nixpkgs.nixlore.dev>
References: <361201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361201#issuecomment-2613908131
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about this zlib issue. I can build 1.10.8 with your branch but I can't start it on my NixOS machine since it fails to find a system `libz.so.1`. How are we to live with this?

The old 1.10.4 on master works for me on NIxOS.
