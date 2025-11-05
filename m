From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 05 Nov 2025 15:04:41 +0000
Message-ID: <404187.rc2494958550@nixpkgs.nixlore.dev>
In-Reply-To: <404187.rc2493992547@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.rc2493992547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2494958550
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -1,59 +1,166 @@
> +# SPDX-FileCopyrightText: 2023-2025 Balthazar Patiachvili <ratcornu+programmation@skaven.org>
> +# SPDX-FileCopyrightText: 2025 Hana Kretzer <hanakretzer@gmail.com>
> +#
> +# SPDX-License-Identifier: MIT

Just a way to clearly declare the license and copyright on a file in a machine readable way i suppose :)
You can read more [here](https://spdx.org/licenses/)
