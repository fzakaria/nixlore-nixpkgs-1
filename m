From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: allow customisations of SystemCallFilter
Date: Sun, 02 Mar 2025 19:40:03 +0000
Message-ID: <386345.c2692874166@nixpkgs.nixlore.dev>
In-Reply-To: <386345@nixpkgs.nixlore.dev>
References: <386345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386345#issuecomment-2692874166
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked exactly as it should.
What's better is this scales forward and could likely be used as a standard for other services.*

A default can be configured for other services and then when a user has an edge case this is their way out if needed. Would also be a good idea to allow disabling systemCallFilters entirely with `systemCallFilter.enable = false;`. This way we have a quick method to rule out filters during debugging a service.
