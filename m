From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodeinfo: adopt new package style
Date: Sat, 26 Oct 2024 19:20:24 +0000
Message-ID: <351480.r2397331167@nixpkgs.nixlore.dev>
In-Reply-To: <351480@nixpkgs.nixlore.dev>
References: <351480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351480#pullrequestreview-2397331167
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

You could replace `sourceRoot` with `modRoot = "./cli";` offered by `buildGoModule`.
Also most go packages set `ldflags = [ "-s" "-w" ];` to reduce the binary size.

Reviewed-by: zi3m5f <zi3m5f@users.noreply.github.com>
