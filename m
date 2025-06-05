From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: microsoft/edit
Date: Thu, 05 Jun 2025 00:18:57 +0000
Message-ID: <409392.c2942150461@nixpkgs.nixlore.dev>
In-Reply-To: <409392@nixpkgs.nixlore.dev>
References: <409392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409392#issuecomment-2942150461
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put in in the NUR (not synced yet but it will in a couple hours) as `nur.repos.dtomvan.microsoft-edit` (after the linked PR) that pulls in rustc nightly as binaries through fenix (optionally from `nix-community.cachix.org`) so you don't have to rebuild the world if you want to try it.
