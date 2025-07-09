From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pebble: re-enable darwin tests
Date: Wed, 09 Jul 2025 17:27:25 +0000
Message-ID: <423574.c3053443025@nixpkgs.nixlore.dev>
In-Reply-To: <423574@nixpkgs.nixlore.dev>
References: <423574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423574#issuecomment-3053443025
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, it works for me with `sandbox = relaxed`. But Hydra builds Darwin packages with sandbox disabled.
