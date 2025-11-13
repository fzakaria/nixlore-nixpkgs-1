From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Thu, 13 Nov 2025 20:14:58 +0000
Message-ID: <413335.rc2524810554@nixpkgs.nixlore.dev>
In-Reply-To: <413335.patch.2149335e0b35@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev> <413335.patch.2149335e0b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#discussion_r2524810554
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix

We don't have to be blocked on the tests. You already did some good progress on this which is nice, but we should just disable them for now with a message saying they're still in progress, then follow this up in the future.
