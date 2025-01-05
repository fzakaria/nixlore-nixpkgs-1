From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-adventure: init at 1.20
Date: Sun, 05 Jan 2025 03:35:27 +0000
Message-ID: <370955.r2530820177@nixpkgs.nixlore.dev>
In-Reply-To: <370955@nixpkgs.nixlore.dev>
References: <370955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370955#pullrequestreview-2530820177
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`substituteInPlace` was indeed the right call. It's pretty normal to substitute FHS paths with Nix paths in `patchPhase`.
