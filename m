From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-firewall-tool: misc improvements
Date: Mon, 30 Dec 2024 17:57:46 +0000
Message-ID: <365207.c2565768264@nixpkgs.nixlore.dev>
In-Reply-To: <365207@nixpkgs.nixlore.dev>
References: <365207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365207#issuecomment-2565768264
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this broke the installer tests because of the filesets bug; see https://github.com/NixOS/nixpkgs/pull/369459. We should really make sure filesets don‘t get used inside Nixpkgs in CI somehow.
