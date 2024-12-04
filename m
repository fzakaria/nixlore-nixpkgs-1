From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino: Boards manager window is empty
Date: Wed, 04 Dec 2024 07:49:06 +0000
Message-ID: <361626.c2516438600@nixpkgs.nixlore.dev>
In-Reply-To: <361626@nixpkgs.nixlore.dev>
References: <361626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361626#issuecomment-2516438600
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Boards Manager works for me (has content) when I run `nix-build -A arduino && ./result/bin/arduino` from a nixpkgs checkout in branches nixos-24.05, nixos-24.11 and nixpkgs-unstable. I run NixOS 24.05 with GNOME, which I fear might be relevant. (Maybe some missing runtime dep that GNOME happens to pull in?)

What desktop do you use?
