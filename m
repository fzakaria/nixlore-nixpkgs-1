From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtiofsd: 1.10.1 -> 1.11.0
Date: Sun, 09 Jun 2024 13:33:57 +0000
Message-ID: <318442.r2106216366@nixpkgs.nixlore.dev>
In-Reply-To: <318442@nixpkgs.nixlore.dev>
References: <318442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318442#pullrequestreview-2106216366
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not compatible with our current version of Cloud Hypervisor (but will be with v40), and possibly other rust-vmm-based VMMs.

See https://github.com/rust-vmm/vhost/pull/243.
