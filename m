From: "nicodemus26" <nicodemus26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] niimprint: init at 0.1.0
Date: Wed, 21 May 2025 22:33:43 +0000
Message-ID: <409562.c2899416996@nixpkgs.nixlore.dev>
In-Reply-To: <409562@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562#issuecomment-2899416996
X-GitHub-Login: nicodemus26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I seem to have developed `default.nix` on an older fork of `master` and now upstream's `pillow` library is not compatible with the package. I'll need to take a look at testing pillow 11 in this app.
