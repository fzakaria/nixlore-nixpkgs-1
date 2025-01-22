From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Wed, 22 Jan 2025 13:14:36 +0000
Message-ID: <375376.c2607221156@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2607221156
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something I've just noticed is that the systemd derivation in the `nixpkgs_2` input of both flake locks is the same derivation. So it's not even like we're in that questionable territory of `daemon-reexec`'ing between different systemd versions. Very odd.
