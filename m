From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us on nix-os unstable won't launch and maxes out system memory usage
Date: Thu, 16 Jan 2025 19:22:31 +0000
Message-ID: <371488.c2596634719@nixpkgs.nixlore.dev>
In-Reply-To: <371488@nixpkgs.nixlore.dev>
References: <371488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371488#issuecomment-2596634719
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should tear down the latest flatpak (https://github.com/flathub/us.zoom.Zoom/pull/504) and diff it with the flatpak for 6.2.10 (https://github.com/flathub/us.zoom.Zoom/pull/493).
