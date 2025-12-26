From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: don't force graphical-session.target activation for UWSM sessions
Date: Fri, 26 Dec 2025 15:46:50 +0000
Message-ID: <391801.c3693036499@nixpkgs.nixlore.dev>
In-Reply-To: <391801@nixpkgs.nixlore.dev>
References: <391801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391801#issuecomment-3693036499
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, `niri-session` now just execs `niri` if started as a MainPID of a unit: https://github.com/YaLTeR/niri/commit/88339633b1dcbbafc42f1be6f51cc1ec8d895239
