From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duplicity: 0.8.23 -> 2.2.3
Date: Wed, 03 Jul 2024 09:48:43 +0000
Message-ID: <299405.rc1663913720@nixpkgs.nixlore.dev>
In-Reply-To: <299405.patch.74228bb627b3@nixpkgs.nixlore.dev>
References: <299405@nixpkgs.nixlore.dev> <299405.patch.74228bb627b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299405#discussion_r1663913720
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix

Pydrive backend appears to require `httplib2` (it might be propagated somewhere) – but apparently the backend is [deprecated](https://gitlab.com/duplicity/duplicity/-/commit/c444d0f09e839c56704e674c06f384136726a2c7) in favour of gdrive:

https://gitlab.com/duplicity/duplicity/-/compare/rel.0.8.23...rel.2.2.3?page=10#19359a61ae2446b51b549167b014da2fcf265768
