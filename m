From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5: fix mistake
Date: Tue, 14 Nov 2023 19:56:50 +0000
Message-ID: <267503.r1730653623@nixpkgs.nixlore.dev>
In-Reply-To: <267503@nixpkgs.nixlore.dev>
References: <267503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267503#pullrequestreview-1730653623
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixos-unstable-small is currently broken by this (`plasma5Packages` doesn't contain several required members, like `plasma5`), and the fix works

Reviewed-by: andrevmatos <andrevmatos@users.noreply.github.com>
