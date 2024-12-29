From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell-extension-clipboard-history / gnomeExtensions.clipboard-history does not work
Date: Sun, 29 Dec 2024 15:58:05 +0000
Message-ID: <368998.c2564766596@nixpkgs.nixlore.dev>
In-Reply-To: <368998@nixpkgs.nixlore.dev>
References: <368998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368998#issuecomment-2564766596
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, the [extensions.json](https://github.com/NixOS/nixpkgs/blob/634fd46801442d760e09493a794c4f15db2d0cbb/pkgs/desktops/gnome/extensions/extensions.json) appears to specify a version `45` (line 5006), but there's only a [`44`](https://github.com/SUPERCILEX/gnome-clipboard-history/blob/e84e26680d44e1de30e2cbbed9e01af80ddfc2ef/metadata.json#L3) upstream...
