From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 14:38:30 +0000
Message-ID: <396271.c2780769273@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780769273
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @dtomvan, that QML cleanup tip is solid, 168M to 46M is a huge win and definitely lines up with the goal of keeping things lean.

To be clear, it only _replaces_ the DEB Qt/QML libs with the nixpkgs ones. So in a vacuum this only moves the libs to a different place in the nix store.

But for plasma users or other people heavily relying on the Qt ecosystem this probably does save them a little over 100MiB when they install FDM from hydra. (are binary packages built by hydra, I thougjt not?)
