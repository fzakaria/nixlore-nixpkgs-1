From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix error on nixos-rebuild if no profiles are present
Date: Tue, 06 Feb 2024 16:24:47 +0000
Message-ID: <283900.c1930231330@nixpkgs.nixlore.dev>
In-Reply-To: <283900@nixpkgs.nixlore.dev>
References: <283900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283900#issuecomment-1930231330
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further thought, I am re-opening this PR: Even though #285915 is cleaner, it involves a mass rebuild of thousands of packages. The approach in this PR does not require a mass rebuild. It may be preferable.
