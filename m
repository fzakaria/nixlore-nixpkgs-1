From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] Electron updates
Date: Mon, 01 Jan 2024 11:24:47 +0000
Message-ID: <276896.c1873285024@nixpkgs.nixlore.dev>
In-Reply-To: <276896@nixpkgs.nixlore.dev>
References: <276896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276896#issuecomment-1873285024
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor : please clear your nix store and try again, this is most likely caused by hardlinking (nix-store --optimise) or similar
