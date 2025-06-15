From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owi: init at 0.2-unstable-2025-05-05
Date: Sun, 15 Jun 2025 02:39:56 +0000
Message-ID: <414133.c2973443941@nixpkgs.nixlore.dev>
In-Reply-To: <414133@nixpkgs.nixlore.dev>
References: <414133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414133#issuecomment-2973443941
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please elaborate what is the issue with the current state (before this PR) of the `ocamlPackages.z3` library? Your comment does not match my own observations.

SMTML would not correctly compile/detect the z3 library in the old way of packaging it.
