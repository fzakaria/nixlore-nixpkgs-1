From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard-rs: init at 0.8.0-unstable-2023-11-27
Date: Sat, 13 Jan 2024 00:46:46 +0000
Message-ID: <280271.c1890190706@nixpkgs.nixlore.dev>
In-Reply-To: <280271@nixpkgs.nixlore.dev>
References: <280271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280271#issuecomment-1890190706
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin builds are failing, please take a look at them if you can.

Set `platforms = lib.platforms.linux` since it seems `wayland-client` in Rust doesn't support Darwin.
