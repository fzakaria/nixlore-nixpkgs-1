From: "Nyxerproject" <Nyxerproject@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 01 Dec 2024 01:40:27 +0000
Message-ID: <350069.rc1864697244@nixpkgs.nixlore.dev>
In-Reply-To: <350069.rc1864375146@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev> <350069.rc1864375146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#discussion_r1864697244
X-GitHub-Login: Nyxerproject
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/wivrn/force-enable-steamvr_lh.patch b/pkgs/applications/video/wivrn/force-enable-steamvr_lh.patch

It was added to support motoc and mixed steamvr driver + wivrn set ups. I tried to get it w/o the patch a long time ago but wivrn will fail to build monado.
