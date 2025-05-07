From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxide-rs: 0.9.0+20241204.0.0 -> 0.12.0+20250604.0.0
Date: Wed, 07 May 2025 16:02:15 +0000
Message-ID: <403094.c2859160419@nixpkgs.nixlore.dev>
In-Reply-To: <403094@nixpkgs.nixlore.dev>
References: <403094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403094#issuecomment-2859160419
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested it locally with `nom-build . -A oxide-rs.src --check` on both PR commit and when merged onto master, unable to reproduce the error.

@ofborg build oxide-rs oxide-rs.passthru.tests
