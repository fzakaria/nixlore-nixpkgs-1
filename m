From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix locale archive path
Date: Sun, 02 Feb 2025 19:55:48 +0000
Message-ID: <375062.c2629532302@nixpkgs.nixlore.dev>
In-Reply-To: <375062@nixpkgs.nixlore.dev>
References: <375062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375062#issuecomment-2629532302
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The proper way to fix it is to upstream a fix into systemd. I know that would take a lot of time, so I think patching systemd is a better solution.

How would an upstream fix for this look like? We cannot have this be a meson option, `config.i18n.glibcLocales` is nixos configuration, so not known at build time of systemd.
