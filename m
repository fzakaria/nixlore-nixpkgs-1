From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: add loongarch64-linux to bad platforms
Date: Tue, 24 Jun 2025 15:23:53 +0000
Message-ID: <402906.c3000951310@nixpkgs.nixlore.dev>
In-Reply-To: <402906@nixpkgs.nixlore.dev>
References: <402906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402906#issuecomment-3000951310
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make sure package maintainers are CCed on changes like this. In this case the right thing to do would be to list supported Linux architectures rather than treating loongarch64 as an exception, as the package needs arch-specific code.
