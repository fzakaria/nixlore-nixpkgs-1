From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.17.1 -> 0.23.1
Date: Thu, 10 Jul 2025 15:41:54 +0000
Message-ID: <423996.c3057986167@nixpkgs.nixlore.dev>
In-Reply-To: <423996@nixpkgs.nixlore.dev>
References: <423996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423996#issuecomment-3057986167
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #417968 (needs merge)

This uses the previous package expression, which was sourcing from PyPI. The updated package expression in the linked PR changes it to source from GitHub, since upstream now correctly vendors the `Cargo.lock` file.
