From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-zfs-exporter: Add version label to _build_info
Date: Sat, 16 Dec 2023 15:26:15 +0000
Message-ID: <273316.c1858843058@nixpkgs.nixlore.dev>
In-Reply-To: <273316@nixpkgs.nixlore.dev>
References: <273316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273316#issuecomment-1858843058
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't about prometheus

Due to the prefix `github.com/prometheus/common/version` it is in this case.

> but I'd argue that we should instead fix buildGoModule to automatically

I'd suggest to open an issue dedicated to that.

In the meantime I think this patch is OK to merge.
