From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Sun, 02 Mar 2025 15:07:33 +0000
Message-ID: <386060.c2692773498@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2692773498
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to get this support added, but we'll want a nixos test to validate it. Both for this PR and to ensure it continues to work. Are you willing to look into adding one? This test suite is a not trivial, but hopefully the patterns are clear enough. If not, feel free to ask here or on matrix #lxc:nixos.org
