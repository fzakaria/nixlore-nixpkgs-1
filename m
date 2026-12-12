From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: set luit path
Date: Sat, 12 Dec 2026 09:22:10 +0000
Message-ID: <601138.c7649069449@nixpkgs.nixlore.dev>
In-Reply-To: <601138@nixpkgs.nixlore.dev>
References: <601138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601138#issuecomment-7649069449
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reported at: [#600042 (comment)](https://github.com/NixOS/nixpkgs/pull/600042#issuecomment-7639702865)

Could you add `bashNonInteractive` to `buildInputs` to fix shebangs as reported in the same comment as well?
