From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sope: add missing libpq.so dependency
Date: Sun, 13 Jul 2025 13:09:44 +0000
Message-ID: <424804.r3014157357@nixpkgs.nixlore.dev>
In-Reply-To: <424804@nixpkgs.nixlore.dev>
References: <424804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424804#pullrequestreview-3014157357
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't seem like the right approach. Instead providing the correct settings/programs/dependencies to `./configure` seems to be.
