From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.17.1 -> 0.21.0
Date: Mon, 30 Jun 2025 02:03:00 +0000
Message-ID: <421154.c3017506778@nixpkgs.nixlore.dev>
In-Reply-To: <421154@nixpkgs.nixlore.dev>
References: <421154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421154#issuecomment-3017506778
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #417968 

This uses the previous package expression, which was sourcing from PyPI. The updated package expression in the linked PR changes it to source from GitHub, since upstream now correctly vendors the `Cargo.lock` file.
