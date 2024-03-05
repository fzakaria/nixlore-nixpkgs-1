From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: add the ability to set initial preferences
Date: Tue, 05 Mar 2024 15:54:40 +0000
Message-ID: <293251.rc1513074531@nixpkgs.nixlore.dev>
In-Reply-To: <293251.patch.960f93fd4fdb@nixpkgs.nixlore.dev>
References: <293251@nixpkgs.nixlore.dev> <293251.patch.960f93fd4fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293251#discussion_r1513074531
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/patches/chromium-initial-prefs.patch b/pkgs/applications/networking/browsers/chromium/patches/chromium-initial-prefs.patch

The file patched here (`first_run_internal_linux.cc`) appears to be extremely rarely modified upstream.

Meaning very low maintenance on our side to rebase that patch. That's good.
