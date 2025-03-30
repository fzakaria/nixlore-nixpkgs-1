From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Sun, 30 Mar 2025 02:33:18 +0000
Message-ID: <393512.rc2020049830@nixpkgs.nixlore.dev>
In-Reply-To: <393512.rc2020045761@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.rc2020045761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2020049830
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

I could certainly take a look into that. I suppose I'd only need to check for patches for CVE-2024-53920 and CVE-2025-1244, right?
