From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Tue, 15 Jul 2025 15:28:16 +0000
Message-ID: <425431.c3074134408@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-3074134408
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this issue!
For now can you try to see if this issue is still reproducing using the latest version: https://github.com/NixOS/nixpkgs/pull/424815

EDIT: If you have flake support on, you can test this directly using nix run.
`nix run github:Steinhagen/nixpkgs/protonvpn-4-9-7#protonvpn-gui`
Before running it, make sure that you don't have a process up and running of the previous protonvpn version.
