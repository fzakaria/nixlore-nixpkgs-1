From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix systemd when systemd-boot is disabled
Date: Thu, 01 Aug 2024 12:55:12 +0000
Message-ID: <330296.c2262970383@nixpkgs.nixlore.dev>
In-Reply-To: <330296@nixpkgs.nixlore.dev>
References: <330296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330296#issuecomment-2262970383
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also. I'm curious if maybe for better maintainability we should move the `upstreamUnits` logic **into** the systemd package proper.
