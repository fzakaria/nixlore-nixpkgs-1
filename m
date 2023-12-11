From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-zfs-exporter: Add version label to _build_info
Date: Mon, 11 Dec 2023 14:24:58 +0000
Message-ID: <273316.c1850184818@nixpkgs.nixlore.dev>
In-Reply-To: <273316@nixpkgs.nixlore.dev>
References: <273316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273316#issuecomment-1850184818
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing wrong with this, but I'd argue that we should instead fix `buildGoModule` to automatically inject this as *every* go-thing we build needs this.
