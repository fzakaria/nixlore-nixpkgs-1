From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Mon, 07 Apr 2025 10:46:39 +0000
Message-ID: <344875.c2782895874@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2782895874
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mausch Sounds like you're not on unstable (Mesa depends on the version installed in Nixos). Please try `NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:RohanHart/nixpkgs/aws-workspace-2024.8.5191-24.11#aws-workspaces` instead which is my old branch off of 24.11
