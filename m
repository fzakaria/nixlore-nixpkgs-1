From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: move nix.nixPath into nix.settings.nix-path
Date: Mon, 05 Oct 2026 11:39:55 +0000
Message-ID: <336545.c5993692485@nixpkgs.nixlore.dev>
In-Reply-To: <336545@nixpkgs.nixlore.dev>
References: <336545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336545#issuecomment-5993692485
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please not that cppnix is not the only implementation supported in NixOS, this breaks the NIX_PATH management for all systems that use Lix. cc @RaitoBezarius who closed https://git.lix.systems/lix-project/lix/issues/89
