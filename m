From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add missing installPhase hooks
Date: Thu, 22 Jan 2026 00:53:06 +0000
Message-ID: <333527.c3781913806@nixpkgs.nixlore.dev>
In-Reply-To: <333527@nixpkgs.nixlore.dev>
References: <333527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333527#issuecomment-3781913806
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed the 2 problematic hit manually:
- `pkgs/applications/editors/cudatext/default.nix`
- `pkgs/applications/networking/cluster/hadoop/default.nix`
