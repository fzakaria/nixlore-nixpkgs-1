From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanhub-import: 1.0.7 -> 1.2.0
Date: Mon, 24 Mar 2025 22:52:23 +0000
Message-ID: <388138.r2711850486@nixpkgs.nixlore.dev>
In-Reply-To: <388138@nixpkgs.nixlore.dev>
References: <388138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388138#pullrequestreview-2711850486
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the motivation for moving this away from the `python3Packages` set? If you want to stick to this, please add an entry in `pkgs/top-level/python-aliases.nix`.
