From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Mon, 15 Jul 2024 07:39:45 +0000
Message-ID: <324248.c2227874488@nixpkgs.nixlore.dev>
In-Reply-To: <324248@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#issuecomment-2227874488
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does a derivation not working when you update Xcode, which Nix has no control over, protect "us?" I could understand the argument if this was used internally in Nixpkgs but it can't because it's impure.

And you can guarantee no one will run into nasty compatibility issues between 14.3 and 15.3?
