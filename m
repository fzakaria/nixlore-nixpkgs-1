From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracy: 0.10 -> 0.11.1 + other changes
Date: Wed, 23 Oct 2024 20:03:30 +0000
Message-ID: <328253.c2433328325@nixpkgs.nixlore.dev>
In-Reply-To: <328253@nixpkgs.nixlore.dev>
References: <328253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328253#issuecomment-2433328325
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this @paveloom 

I've checked your changes, the conflicts are due to the `stdenv.isXXX -> stdenv.hostPlatform.isXXX` treewide rename. Just changing those will fix it. Tested it and it works fine. Could you rebase, please?
