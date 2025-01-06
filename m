From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kmscon does not reset when login shell exits
Date: Mon, 06 Jan 2025 23:46:46 +0000
Message-ID: <315198.c2574125621@nixpkgs.nixlore.dev>
In-Reply-To: <315198@nixpkgs.nixlore.dev>
References: <315198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315198#issuecomment-2574125621
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed by https://github.com/Aetf/kmscon/pull/96. See `nix run github:jflanglois/debug-kmscon/fix`. After that's merged, next step should be to point at Aetf's fork of kmscon for nixpkgs.
