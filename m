From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alterware-launcher: init at 0.11.2
Date: Sun, 23 Mar 2025 21:17:19 +0000
Message-ID: <392449.r2708807078@nixpkgs.nixlore.dev>
In-Reply-To: <392449@nixpkgs.nixlore.dev>
References: <392449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392449#pullrequestreview-2708807078
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`result/bin` only contains alterware-launcher and the github only refers to itself as alterware-launcher, so the package should be called `alterware-launcher`. Please also move the package to `pkgs/by-name/al/alterware-launcher` and rename the pr and commit.
