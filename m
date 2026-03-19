From: "spr0u" <spr0u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak cannot find system fonts
Date: Thu, 19 Mar 2026 07:18:38 +0000
Message-ID: <345517.c4088292441@nixpkgs.nixlore.dev>
In-Reply-To: <345517@nixpkgs.nixlore.dev>
References: <345517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345517#issuecomment-4088292441
X-GitHub-Login: spr0u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a similar issue with Flatpak GTK apps rendering all text as tofu after a recent nixos-unstable update. It was resolved by deleting `~/.var/app/<app>/cache/fontconfig` for the affected apps.
