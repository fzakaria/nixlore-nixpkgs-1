From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah-unwrapped: 1.34.0 -> 1.34.1
Date: Wed, 28 Feb 2024 15:19:53 +0000
Message-ID: <291603.c1969212347@nixpkgs.nixlore.dev>
In-Reply-To: <291603@nixpkgs.nixlore.dev>
References: <291603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291603#issuecomment-1969212347
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao should we make it skip tests for x86_64-darwin somehow ? And can we do it in a follow-up (just so that we ship that bugfix release) since it was already failing on the 1.34.0 PR ?
