From: "xxxbrian" <xxxbrian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexttrace: fix darwin build by adding -checklinkname=0 flag
Date: Fri, 30 May 2025 13:46:13 +0000
Message-ID: <402975.c2922446090@nixpkgs.nixlore.dev>
In-Reply-To: <402975@nixpkgs.nixlore.dev>
References: <402975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402975#issuecomment-2922446090
X-GitHub-Login: xxxbrian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xxxbrian Please run `nixfmt pkgs/by-name/ne/nexttrace/package.nix` to clear the CI failure on nix formatting check.

@codgician The failure on nix formatting check does not originate from `pkgs/by-name/ne/nexttrace/package.nix`, but from other files in the repo. Maybe better to keep consistent in this PR to avoid conflicts?
