From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uutils-coreutils: move to by-name, add versionCheckHook
Date: Thu, 09 Jan 2025 14:56:52 +0000
Message-ID: <372336.r2540153561@nixpkgs.nixlore.dev>
In-Reply-To: <372336@nixpkgs.nixlore.dev>
References: <372336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372336#pullrequestreview-2540153561
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `elmPackages` only fail to build because of ghc, which is also broken on master (see #367686). LGTM.

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
