From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.2.6 -> 1.3.1
Date: Tue, 16 Jan 2024 15:43:32 +0000
Message-ID: <278784.c1894007067@nixpkgs.nixlore.dev>
In-Reply-To: <278784@nixpkgs.nixlore.dev>
References: <278784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278784#issuecomment-1894007067
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the aarch64-linux is [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.278784&attempt_id=319465a3-bd31-4e94-9b1b-c2338c4f73c2) to build.
argh. aarch64 hasn't moved to gcc13, it is just x86-64. i guess the gcc13stdenv are needed. sorry about that.
