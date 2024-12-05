From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] obs-studio-plugins.obs-ndi: fix deprecation errors
Date: Thu, 05 Dec 2024 06:42:02 +0000
Message-ID: <361971.c2519336896@nixpkgs.nixlore.dev>
In-Reply-To: <361971@nixpkgs.nixlore.dev>
References: <361971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361971#issuecomment-2519336896
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does affect the Qt version on this release, since the deprecation goes back to 6.5: https://github.com/qt/qtbase/commit/8c8d6ff7b6e2e6b1b673051685f1499ae4d65e05
