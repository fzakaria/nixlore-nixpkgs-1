From: "muggenhor" <muggenhor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: prevent install phase from touching files outside of Nix store
Date: Fri, 17 May 2024 10:05:21 +0000
Message-ID: <311918.c2117210109@nixpkgs.nixlore.dev>
In-Reply-To: <311918@nixpkgs.nixlore.dev>
References: <311918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311918#issuecomment-2117210109
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did a full rebuild (without this change) with `sandbox = relaxed` and I'm not getting the same error. So this change isn't necessary.
