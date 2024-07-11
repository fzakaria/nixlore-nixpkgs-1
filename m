From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm-session-manager-plugin: migrate to buildGoModule
Date: Thu, 11 Jul 2024 13:21:51 +0000
Message-ID: <318850.c2222929218@nixpkgs.nixlore.dev>
In-Reply-To: <318850@nixpkgs.nixlore.dev>
References: <318850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318850#issuecomment-2222929218
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please perform the move to by-name in a separate commit so Git can detect the rename and e.g. `git log --follow` works and diff is improved.
