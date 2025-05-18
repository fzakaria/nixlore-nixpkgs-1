From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 18 May 2025 09:39:13 +0000
Message-ID: <287923.c2888888099@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2888888099
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use lib.optionals when dealing with attributes that are lists. It is easier to read and also reduce the Nix language cognitive load for newcomers.
