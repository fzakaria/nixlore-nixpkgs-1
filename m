From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: 1.4.0 -> 1.4.0-unstable-2025-06.24
Date: Tue, 24 Jun 2025 14:32:55 +0000
Message-ID: <419555.c3000749117@nixpkgs.nixlore.dev>
In-Reply-To: <419555@nixpkgs.nixlore.dev>
References: <419555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419555#issuecomment-3000749117
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is security related it probably should be tagged for backport. Ideally we would check if `guix pull` works; unfortunately I won’t have time for that today but it doesn’t have to block the PR.

I logged `c1d307d80afca4a8efe1cd4e7455f5f04ed72406` limited to `nix/` and don’t see any recent changes that seem like security fixes, though. But I also don’t see the disclosure itself yet at https://discourse.nixos.org/t/pre-disclosure-announcement-security-advisory-for-nix-and-lix-on-june-24-2025/65831 or https://yhetil.org/guix/wWKEDyCiBBCyGtt_nN7UYxlID-C6VGD-157WtgUNbFNS4QHNGc0CG_sXEtl4vbA5K9ZuEWPvTwQO6shDxopbyTt-DDt9Fz85Xj9jv-McmjA=@protonmail.com/T/#u or https://codeberg.org/guix/artwork/commits/branch/master so if you have more information than me feel free to proceed
