From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: suffix PATH rather than prefix
Date: Wed, 01 Jan 2025 20:13:03 +0000
Message-ID: <370022.c2567132163@nixpkgs.nixlore.dev>
In-Reply-To: <370022@nixpkgs.nixlore.dev>
References: <370022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370022#issuecomment-2567132163
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's sneaky if the nix version changes without the user knowing and there might be subtle differences between versions

Yes of course but I think that's an argument *for* doing this. Ideally, any nix-dependent process should use the same Nix as the nix-daemon which is the one in the environment.
