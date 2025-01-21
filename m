From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam-cli: init at 0.4
Date: Tue, 21 Jan 2025 10:19:00 +0000
Message-ID: <374524.c2604291290@nixpkgs.nixlore.dev>
In-Reply-To: <374524@nixpkgs.nixlore.dev>
References: <374524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374524#issuecomment-2604291290
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The repo provides 2 binaries, a CLI and a GUI.
> 
> This PR only packages the CLI for now.

Maybe we should name the package `eduroam` and build both ? It shouldn't be too hard (just adding `geteduroam-gui` to the list of `subPackages`).
Eventually, we could make the GUI "opt-in" (or opt-out) with a `withGUI` input.
