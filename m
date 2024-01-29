From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: 9.10.0 -> 10.0.0
Date: Mon, 29 Jan 2024 21:34:42 +0000
Message-ID: <281303.c1915612587@nixpkgs.nixlore.dev>
In-Reply-To: <281303@nixpkgs.nixlore.dev>
References: <281303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281303#issuecomment-1915612587
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixops-unstable is also broken on nixpkgs master with the same issue. vagrant now builds on nixpkgs master.

virt-manager needed a patch from upstream master. Pushed.

Also rebased this PR and fixed the commit message since there was a staging merge on nixpkgs master. NixOS tests are green.
