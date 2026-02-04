From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Wed, 04 Feb 2026 05:12:10 +0000
Message-ID: <407091.c3845359361@nixpkgs.nixlore.dev>
In-Reply-To: <407091@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#issuecomment-3845359361
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal no it won't fail with `pipefail` since stderr output doesn't affect pipeline exit codes.
