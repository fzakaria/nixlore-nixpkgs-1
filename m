From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirage-crypto-rng: remove spurious mtime dependency
Date: Wed, 10 Jan 2024 20:31:17 +0000
Message-ID: <280077.r1814117165@nixpkgs.nixlore.dev>
In-Reply-To: <280077@nixpkgs.nixlore.dev>
References: <280077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280077#pullrequestreview-1814117165
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you are at it, can you please remove the unused `ocaml_lwt` parameter and the redundant `duneVersion` attribute? Thanks.
