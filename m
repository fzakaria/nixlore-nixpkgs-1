From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-firewall-tool: fix cross compilation
Date: Sat, 04 Jan 2025 00:34:26 +0000
Message-ID: <370109.c2569965002@nixpkgs.nixlore.dev>
In-Reply-To: <370109@nixpkgs.nixlore.dev>
References: <370109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370109#issuecomment-2569965002
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got duplicated in #370712. I almost made a third PR about this but realized I should look if anyone else already did :P I think I prefer the approach in #370712, since it just uses normal native inputs.
