From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: avoid retriggering workflows after adding "has: port to stable" label
Date: Sat, 24 May 2025 07:33:03 +0000
Message-ID: <410099.c2906550777@nixpkgs.nixlore.dev>
In-Reply-To: <410099@nixpkgs.nixlore.dev>
References: <410099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410099#issuecomment-2906550777
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged, the backport job ran and added the "port to stable" label, but [no additional skipped run appears.](https://github.com/NixOS/nixpkgs/actions/workflows/backport.yml?query=branch%3Aci-backport-no-extra-run) Works.
