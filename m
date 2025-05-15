From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zint: split library and GUI
Date: Thu, 15 May 2025 10:37:40 +0000
Message-ID: <407308.rc2090868280@nixpkgs.nixlore.dev>
In-Reply-To: <407308.patch.c866bcb72751@nixpkgs.nixlore.dev>
References: <407308@nixpkgs.nixlore.dev> <407308.patch.c866bcb72751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407308#discussion_r2090868280
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zint-qt/package.nix b/pkgs/by-name/zi/zint-qt/package.nix

Should not `cmakeFlags` and `postInstall` also reflect `withGUI`?
