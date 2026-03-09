From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Mon, 09 Mar 2026 07:44:55 +0000
Message-ID: <302300.c4021796063@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-4021796063
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sedlund well, I guess lzo-rle is the default because zstd is not built by default.
But imho it makes very little sense to leave it at default, as lz4 is strictly better for it, and zstd brings very measurable compression improvements (at some CPU cost)
