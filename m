From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: install libraries with correct sonames
Date: Sun, 22 Sep 2024 18:01:36 +0000
Message-ID: <343706.r2320897469@nixpkgs.nixlore.dev>
In-Reply-To: <343706@nixpkgs.nixlore.dev>
References: <343706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343706#pullrequestreview-2320897469
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Most of the libraries are internal-only and are only ever used with their full versions so technically don't need unversioned symlinks, but there is no way to separate these from the public apis. So this is fine.

Reviewed-by: Kiskae <Kiskae@users.noreply.github.com>
