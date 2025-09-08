From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.23.1 -> 1.24.0
Date: Mon, 08 Sep 2025 16:42:00 +0000
Message-ID: <423023.c3267118923@nixpkgs.nixlore.dev>
In-Reply-To: <423023@nixpkgs.nixlore.dev>
References: <423023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423023#issuecomment-3267118923
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this broke *-darwin builds.  Example:
https://hydra.nixos.org/build/303744066

(I checked locally that just reverting this PR fixes the build for me.)
