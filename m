From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: 0.27.1 -> 0.28.0
Date: Thu, 12 Sep 2024 11:38:56 +0000
Message-ID: <340060.r2300042283@nixpkgs.nixlore.dev>
In-Reply-To: <340060@nixpkgs.nixlore.dev>
References: <340060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340060#pullrequestreview-2300042283
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you also bump the tanka version while we're at it?

The upstream change only landed around 0.28.0, makes little sense to add fixes for some version we have not packaged yet. I can at least confirm that the build is broken as you explained on 0.28.1: [r-ryantm logs](https://nixpkgs-update-logs.nix-community.org/tanka/2024-09-06.log).
