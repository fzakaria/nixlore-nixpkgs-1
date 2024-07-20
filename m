From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzztrax: fix build with clang 16
Date: Sat, 20 Jul 2024 12:47:34 +0000
Message-ID: <328591.c2241142445@nixpkgs.nixlore.dev>
In-Reply-To: <328591@nixpkgs.nixlore.dev>
References: <328591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328591#issuecomment-2241142445
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I correct in assuming that this is hitting darwin users?

They would be the primarily affected users since Darwin uses clang by default. I encountered the issue while running `nixpkgs-review` on https://github.com/NixOS/nixpkgs/pull/328586.
