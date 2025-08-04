From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.logs: 0.8.0 -> 0.9.0
Date: Mon, 04 Aug 2025 09:05:13 +0000
Message-ID: <424216.c3149734295@nixpkgs.nixlore.dev>
In-Reply-To: <424216@nixpkgs.nixlore.dev>
References: <424216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424216#issuecomment-3149734295
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question is whether we need `logs` for OCaml >= 4.08 && < 4.14 (which is the support window of logs 0.8.0, note that the version check was already incorrect) going foward.
