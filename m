From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.systems.equals when comparing elaborated systems
Date: Thu, 13 Jun 2024 15:45:33 +0000
Message-ID: <319552.c2166054012@nixpkgs.nixlore.dev>
In-Reply-To: <319552@nixpkgs.nixlore.dev>
References: <319552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319552#issuecomment-2166054012
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the right solution, this destroys eval performance. We need to re-create this PR https://github.com/NixOS/nixpkgs/pull/238331.
