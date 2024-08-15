From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: fix dependencies
Date: Thu, 15 Aug 2024 02:22:31 +0000
Message-ID: <334366.r2239520111@nixpkgs.nixlore.dev>
In-Reply-To: <334366@nixpkgs.nixlore.dev>
References: <334366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334366#pullrequestreview-2239520111
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Should be fine. For other maintainers, 2024.8 makes daphne optional, and opencontainers runs on a custom version to get rid of warnings, but should be fine running on the latest packaged version in nixpkgs. Also, Facebook SDK is removed as a dependency in 2024.8

Reviewed-by: rissson <rissson@users.noreply.github.com>
