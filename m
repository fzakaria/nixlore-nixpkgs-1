From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Install git if flake support is enabled
Date: Thu, 11 Jul 2024 07:53:57 +0000
Message-ID: <326020.c2222273426@nixpkgs.nixlore.dev>
In-Reply-To: <326020@nixpkgs.nixlore.dev>
References: <326020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326020#issuecomment-2222273426
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't be doing so much for users here. It's rare to encounter users who enable flakes but don't use git at any other time.
