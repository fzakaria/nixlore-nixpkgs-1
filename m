From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meep: 1.30.0 -> 1.30.1
Date: Sun, 25 May 2025 02:25:05 +0000
Message-ID: <410577.r2866706340@nixpkgs.nixlore.dev>
In-Reply-To: <410577@nixpkgs.nixlore.dev>
References: <410577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410577#pullrequestreview-2866706340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than `postPatch`, add `distutils` to `dependencies`.
Replace `${python}/bin/${python.executable}` with `${python.interpreter}`.
`meta.changelog` is missing
