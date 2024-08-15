From: "celesteornato" <celesteornato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem during build with home-manager.users.kcynk.programs.wezterm.enable = true;
Date: Thu, 15 Aug 2024 14:59:34 +0000
Message-ID: <334875.c2291472300@nixpkgs.nixlore.dev>
In-Reply-To: <334875@nixpkgs.nixlore.dev>
References: <334875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334875#issuecomment-2291472300
X-GitHub-Login: celesteornato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seconding the issue, wezterm currently cannot compile on nixos-unstable.  This is presumably due to Rust Stable 1.80 not being able to compile the code anymore.
