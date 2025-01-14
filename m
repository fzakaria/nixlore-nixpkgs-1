From: "mgdbbrt" <mgdbbrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: mesa error
Date: Tue, 14 Jan 2025 09:55:03 +0000
Message-ID: <373273.c2589476708@nixpkgs.nixlore.dev>
In-Reply-To: <373273@nixpkgs.nixlore.dev>
References: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273#issuecomment-2589476708
X-GitHub-Login: mgdbbrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I use the niri package from nixos-24.11 (build against mesa-24.2.8) I get a `Segmentation fault (core dump)` when running with nixGL. Maybe because nixGL injects mesa-24.3.3?
