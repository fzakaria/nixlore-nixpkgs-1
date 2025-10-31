From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Fri, 31 Oct 2025 00:49:48 +0000
Message-ID: <423867.c3470870721@nixpkgs.nixlore.dev>
In-Reply-To: <423867@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#issuecomment-3470870721
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hesiod Tracked by https://github.com/NixOS/nixpkgs/issues/456753
We're using ruby 3.4, but there hasn't been a release with a fix yet (it's going to be fixed in ruby 3.4.8). It might be possible to patch dawarich to add the openssl gem and fix this temporarily tho.
