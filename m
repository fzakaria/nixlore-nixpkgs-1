From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libtransmission_4 on x86_64-darwin
Date: Wed, 30 Oct 2024 01:49:19 +0000
Message-ID: <323464.c2445649225@nixpkgs.nixlore.dev>
In-Reply-To: <323464@nixpkgs.nixlore.dev>
References: <323464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323464#issuecomment-2445649225
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up! I can confirm that `nix build 'github:NixOS/nixpkgs/staging-next#libtransmission_4'` succeeds. I think the SDK refactor fixed it.
