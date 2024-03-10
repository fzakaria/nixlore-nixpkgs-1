From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-23.11] hci/nix hotfix
Date: Sun, 10 Mar 2024 08:30:30 +0000
Message-ID: <294085.c1987143178@nixpkgs.nixlore.dev>
In-Reply-To: <294085@nixpkgs.nixlore.dev>
References: <294085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294085#issuecomment-1987143178
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agent 0.9.13 is now the default, with Nix 2.18.
I prefer not to make 0.10 available because of changes in behavior, and extra complexity in the NixOS module to support both.
Those who want to upgrade are recommended to use the `nixosModules` in the `hercules-ci-agent` flake.

agent 0.9.13:
- #294579
