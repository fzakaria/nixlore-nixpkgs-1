From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: unconditional systemd-journald-audit.socket
Date: Sun, 18 May 2025 10:07:25 +0000
Message-ID: <408085.c2888899481@nixpkgs.nixlore.dev>
In-Reply-To: <408085@nixpkgs.nixlore.dev>
References: <408085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408085#issuecomment-2888899481
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mind adding a test similar to https://github.com/NixOS/nixpkgs/pull/384924 that makes sure the unit isn't running in containers?
