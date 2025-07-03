From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{e,f,g,h}*: migrate to format = "pyproject"
Date: Thu, 03 Jul 2025 13:05:34 +0000
Message-ID: <422062.c3032198151@nixpkgs.nixlore.dev>
In-Reply-To: <422062@nixpkgs.nixlore.dev>
References: <422062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422062#issuecomment-3032198151
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those additional relaxed dependencies here (and I think in the first PR as well) look like you fixed some existing build failures.

AFAICT they built fine before this PR.
The changes were add because for some reason the old setuptools hook was more lenient with dependency versions.
