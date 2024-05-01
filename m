From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.1.8 -> 2.2.1
Date: Wed, 01 May 2024 21:14:29 +0000
Message-ID: <291484.rc1586837109@nixpkgs.nixlore.dev>
In-Reply-To: <291484.patch.c9e25644450b@nixpkgs.nixlore.dev>
References: <291484@nixpkgs.nixlore.dev> <291484.patch.c9e25644450b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291484#discussion_r1586837109
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/inject-wx-on-darwin.patch b/pkgs/applications/office/espanso/inject-wx-on-darwin.patch

On my aarch64-darwin system, this file isn't needed at all. If someone can confirm in x86_64-darwin I would advise removing this patch completely.
