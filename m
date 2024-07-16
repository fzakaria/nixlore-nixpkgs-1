From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNOME updates 16-07-2024
Date: Tue, 16 Jul 2024 06:40:43 +0000
Message-ID: <327562.c2230136865@nixpkgs.nixlore.dev>
In-Reply-To: <327562@nixpkgs.nixlore.dev>
References: <327562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327562#issuecomment-2230136865
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use the GNOME update script (through `maintainers/scripts/update.nix`) with the `commit` flag, it will also insert the changelog link to the commit message, making it easier to review.

Aside: We really need something like https://github.com/NixOS/nixpkgs/issues/327572
