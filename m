From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: conditionally leave out some upstream units
Date: Wed, 19 Mar 2025 05:28:11 +0000
Message-ID: <374214.r2696951089@nixpkgs.nixlore.dev>
In-Reply-To: <374214@nixpkgs.nixlore.dev>
References: <374214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374214#pullrequestreview-2696951089
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do the TPM2 features really require building systemd-boot? There's a lot of TPM2 features in systemd that have nothing to do with systemd-boot. Most of them, in fact.
