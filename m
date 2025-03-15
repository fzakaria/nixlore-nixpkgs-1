From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openalSoft: 1.23.1 -> 1.24.2; add nix-update-script
Date: Sat, 15 Mar 2025 14:05:37 +0000
Message-ID: <389769.c2726576923@nixpkgs.nixlore.dev>
In-Reply-To: <389769@nixpkgs.nixlore.dev>
References: <389769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389769#issuecomment-2726576923
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by default, on linux it is linking against pipewire, alsa, pulse. It is also linking against dbus, but that isn't one of the backends.
