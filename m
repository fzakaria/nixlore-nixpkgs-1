From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davfs2: Remove deprecated extraConfig
Date: Sat, 08 Jun 2024 01:07:58 +0000
Message-ID: <316845.c2155737766@nixpkgs.nixlore.dev>
In-Reply-To: <316845@nixpkgs.nixlore.dev>
References: <316845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316845#issuecomment-2155737766
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really needed `lib.mkRemovedOptionModule` with proper replacement instructions, we don't just remove options silently
