From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 3.4.3 -> 3.4.4
Date: Fri, 24 Jan 2025 18:38:21 +0000
Message-ID: <375823.c2613160105@nixpkgs.nixlore.dev>
In-Reply-To: <375823@nixpkgs.nixlore.dev>
References: <375823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375823#issuecomment-2613160105
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
knot-resolver> not ok 29 - AF_UNIX connect(): connect: Connection refused
```
I also heard about that from @K900 on aarch64-linux, but so far I have no idea how that happens.  (and it doesn't seem related to any update of `knot-*`)
