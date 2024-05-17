From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Fri, 17 May 2024 08:23:29 +0000
Message-ID: <312187.c2117012764@nixpkgs.nixlore.dev>
In-Reply-To: <312187@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#issuecomment-2117012764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SGTM. I looked into doing that. I'm familiar with `assertions`, but the difficulty is making sure that the assertion runs, even if `config.security.shadow.enable` is false.

You are searching for lib.mkMerge
