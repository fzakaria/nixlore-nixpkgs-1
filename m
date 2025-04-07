From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libreoffice-qt` requires SAL_USE_VCLPLUGIN to be set to kf5 for KDE Plasma 6
Date: Mon, 07 Apr 2025 07:14:54 +0000
Message-ID: <295015.c2782255297@nixpkgs.nixlore.dev>
In-Reply-To: <295015@nixpkgs.nixlore.dev>
References: <295015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295015#issuecomment-2782255297
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `kf6` UI backend works fine and is deployed in many distros. Build it with `--enable-kf6`. The plain Qt UIs are not quite ready for production yet.
