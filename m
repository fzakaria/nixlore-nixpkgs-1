From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: add landlock, yama, and bpf defaults
Date: Sat, 17 May 2025 10:36:22 +0000
Message-ID: <407748.c2888283525@nixpkgs.nixlore.dev>
In-Reply-To: <407748@nixpkgs.nixlore.dev>
References: <407748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407748#issuecomment-2888283525
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extended test above now passes.

This PR results in the following LSMs being loaded:
- without apparmor: `capability,landlock,yama,bpf`
- with apparmor: `capability,landlock,yama,bpf,apparmor`
