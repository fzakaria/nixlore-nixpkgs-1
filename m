From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Fri, 19 Jan 2024 16:03:24 +0000
Message-ID: <281858.c1900685203@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1900685203
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How comes this alias seems to work in my local build, but not for ofborg?

@lilyinstarlight Explained:

> it intentionally does not (by setting `config.allowAliases = false` for nixpkgs eval) because aliases should not be used within nixpkgs

I fixed that now by using `requests_oauthlib` -> `requests-oauthlib` instead in my revival of `python-modules/kubernetes/18.nix`.
