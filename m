From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Thu, 25 Jul 2024 20:39:29 +0000
Message-ID: <318226.rc1692089627@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692089627
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

Side note: we can't say "unset NIXPKGS_... to use fhs libraries" in the docs either, because this would break nixpkgs libraries back again
