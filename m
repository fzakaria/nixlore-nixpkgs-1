From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.dtc: fix build
Date: Wed, 10 Apr 2024 16:03:27 +0000
Message-ID: <303063.c2047935627@nixpkgs.nixlore.dev>
In-Reply-To: <303063@nixpkgs.nixlore.dev>
References: <303063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303063#issuecomment-2047935627
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I guess the problem with that thinking is that this rebuilds _all_ kernels, not just the ones being updated.  And we'll have a new staging-next soon anyway.
