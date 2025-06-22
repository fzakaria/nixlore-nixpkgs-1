From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sun, 22 Jun 2025 19:39:27 +0000
Message-ID: <417916.c2994400392@nixpkgs.nixlore.dev>
In-Reply-To: <417916@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#issuecomment-2994400392
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the re-run was after the backport was merged. But the PR was created right around the time I merged the backport. So this still runs the old code there, at least in parts. So we'll just need to re-trigger CI in that PR properly and it should be good.
