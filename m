From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: apply patch for CVE-2024-6239
Date: Mon, 01 Jul 2024 00:10:45 +0000
Message-ID: <323260.r2150227508@nixpkgs.nixlore.dev>
In-Reply-To: <323260@nixpkgs.nixlore.dev>
References: <323260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323260#pullrequestreview-2150227508
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `passthru.tests` on nixos x86_64, built applicable `passthru.tests` on macos 12 x86_64. Also built `python3Packages.poppler-qt5`, `gdal`, `vips`, `gegl` on both.

Should this be targeted at staging though?

Reviewed-by: risicle <risicle@users.noreply.github.com>
