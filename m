From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 31.3.0 to 31.4.0
Date: Mon, 02 Jun 2025 18:11:04 +0000
Message-ID: <413218.c2931878082@nixpkgs.nixlore.dev>
In-Reply-To: <413218@nixpkgs.nixlore.dev>
References: <413218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413218#issuecomment-2931878082
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All check failures are due to `Inputs 'owner' and 'repositories' are not set. Creating token for this repository (NixOS/nixpkgs).` in the `actions/create-github-app-token` step.
