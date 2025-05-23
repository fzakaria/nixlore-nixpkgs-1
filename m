From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.tar: 2.6.0 -> 3.3.0 and tar-eio: init at 3.3.0
Date: Fri, 23 May 2025 16:09:17 +0000
Message-ID: <410204.r2864963591@nixpkgs.nixlore.dev>
In-Reply-To: <410204@nixpkgs.nixlore.dev>
References: <410204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410204#pullrequestreview-2864963591
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

default + unix should remove cstruct: https://github.com/mirage/ocaml-tar/commit/9fdff04cf7c48de26c415936c582f5ea8960a4ec

Follow-up… should we include mirage.nix too?
