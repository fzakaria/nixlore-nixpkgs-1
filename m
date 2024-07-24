From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 19:14:03 +0000
Message-ID: <318226.rc1690308644@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1690308644
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff b/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff
> @@ -0,0 +1,36 @@
> +diff --git a/Source/cmSearchPath.cxx b/Source/cmSearchPath.cxx

What are the chances of upstreaming this patch (possibly with modifications)?

Obviously (or not?) answers like "this is too Nixpkgs-specific" are out  of table.
