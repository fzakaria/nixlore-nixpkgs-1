From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gnupg: fix prompt handling
Date: Mon, 09 Sep 2024 11:17:57 +0000
Message-ID: <340738.c2337837770@nixpkgs.nixlore.dev>
In-Reply-To: <340738@nixpkgs.nixlore.dev>
References: <340738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340738#issuecomment-2337837770
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed timeouts.
At most it will be stuck for 15 minutes instead of 1-2 minutes in some step.
