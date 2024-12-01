From: "Nyxerproject" <Nyxerproject@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 01 Dec 2024 01:57:40 +0000
Message-ID: <350069.rc1864701370@nixpkgs.nixlore.dev>
In-Reply-To: <350069.rc1864375146@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev> <350069.rc1864375146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#discussion_r1864701370
X-GitHub-Login: Nyxerproject
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/wivrn/force-enable-steamvr_lh.patch b/pkgs/applications/video/wivrn/force-enable-steamvr_lh.patch

The patch is for "WIVRN_FEATURE_STEAMVR_LIGHTHOUSE". 
it is required to be set true for wivrn to work w/ motoc for lh_devices support
