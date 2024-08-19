From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Mon, 19 Aug 2024 08:24:21 +0000
Message-ID: <335751.c2295967194@nixpkgs.nixlore.dev>
In-Reply-To: <335751@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#issuecomment-2295967194
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will look into documenting this as this will help build Tauri apps on nix

I've made a section for it in the manual already [here](https://github.com/NixOS/nixpkgs/blob/aa6497a787f43d665884708838e4187be2efade3/doc/hooks/tauri.section.md) -- it should work for a vast majority of projects. There's also the [test-app](https://github.com/NixOS/nixpkgs/tree/aa6497a787f43d665884708838e4187be2efade3/pkgs/by-name/ca/cargo-tauri/test-app) showing a real world example with one of the upstream templates
