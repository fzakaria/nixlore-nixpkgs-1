From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: use meilisearch_1_11 for stateVersion below 25.05
Date: Wed, 21 May 2025 08:51:36 +0000
Message-ID: <409336.c2897142026@nixpkgs.nixlore.dev>
In-Reply-To: <409336@nixpkgs.nixlore.dev>
References: <409336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409336#issuecomment-2897142026
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if we do not want to automatically choose the package based on `stateVersion`, I'd still backport `meilisearch_1_11` to 25.05 so users have a chance to migrate their data at all.
