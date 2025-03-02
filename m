From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] linux_xanmod, linux_xanmod_latest: 2025-02-27
Date: Sun, 02 Mar 2025 20:45:35 +0000
Message-ID: <386458.c2692899507@nixpkgs.nixlore.dev>
In-Reply-To: <386458@nixpkgs.nixlore.dev>
References: <386458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386458#issuecomment-2692899507
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't see that it rebuilds 500+ packages when merging into `master`. I guess it should be fine, as all of them are under the xanmod Linux kernel package set. Are there some conventions about how to handle such cases?

kernels always go to `master`.
