From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fprintd: 1.94.2 -> 1.94.3, python312Packages.pypamtest 1.1.3 -> 1.1.5, fix build issues
Date: Sun, 07 Jul 2024 14:23:34 +0000
Message-ID: <325196.c2212468015@nixpkgs.nixlore.dev>
In-Reply-To: <325196@nixpkgs.nixlore.dev>
References: <325196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325196#issuecomment-2212468015
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternative fix: https://gitlab.archlinux.org/archlinux/packaging/packages/pam_wrapper/-/blob/main/pam_wrapper-1.1.5-site-packages.patch

Cool, didn't find that patch when I was looking for a solution 👍 

I'm fine either way. In the end both provide the path for fprintd and fix the build issue on current master
