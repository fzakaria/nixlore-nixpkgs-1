From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 257.3 -> 257.5
Date: Mon, 07 Apr 2025 04:18:50 +0000
Message-ID: <388131.c2781977862@nixpkgs.nixlore.dev>
In-Reply-To: <388131@nixpkgs.nixlore.dev>
References: <388131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388131#issuecomment-2781977862
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this merged into current nixos-unstable locally with `pkgs.systemd.tests`, and the only failures were ones that were already failing. Code looks good to me. Changelog looks good to me.
